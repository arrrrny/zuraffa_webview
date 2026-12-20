#!/usr/bin/env node
// Drives awaitEvaluationScript's Kotlin wrapper outside a device.
//
// The Dart regression test (test/architecture/javascript_evaluation_await_test.dart)
// extracts the wrapper from the Android host, composes each script with the
// real composeJavaScriptEvaluation, and hands both over as one JSON document
// (argv[2]):
//
//   { "interfaceName": "zuraffaWebviewEval",
//     "wrapper": "<the Kotlin string-concatenation expression>",
//     "cases": [{ "name": "number", "script": "<JS to embed>",
//                 "expected": 2 },
//               { "name": "throw", "script": "<JS>",
//                 "expectedException": "boom" }] }
//
// Every case must post exactly one settled JSON text back through the
// evaluation endpoint; the harness asserts the posted value, not the source.

import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { runInThisContext } from 'node:vm';

const input = JSON.parse(readFileSync(process.argv[2], 'utf8'));
const { wrapper, interfaceName, cases } = input;

// Kotlin string templates become JS concatenations. The wrapper is one chain
// of Kotlin string literals, so each interpolation is spliced between quotes.
const wrapperJs = wrapper
  .replaceAll(
    '${JSONObject.quote(evaluationId)}',
    '" + JSON.stringify(evalId) + "',
  )
  .replaceAll('$EVALUATION_INTERFACE_NAME', '" + interfaceName + "')
  .replaceAll('$script', '" + script + "');
const buildWrapper = new Function(
  'evalId',
  'interfaceName',
  'script',
  `return ${wrapperJs};`,
);

const posts = [];
globalThis.window = {
  [interfaceName]: {
    postResult(evaluationId, text) {
      posts.push({ evaluationId, text });
    },
  },
};

const drain = () => new Promise((resolve) => setImmediate(resolve));

let failures = 0;
for (const [index, testCase] of cases.entries()) {
  const label = `${testCase.name} (case ${index})`;
  posts.length = 0;
  const evalId = `eval-${index}`;
  try {
    runInThisContext(buildWrapper(evalId, interfaceName, testCase.script));
    await drain();
    await drain();
    assert.equal(
      posts.length,
      1,
      `${label}: expected exactly one post, got ${posts.length}`,
    );
    const [post] = posts;
    assert.equal(
      post.evaluationId,
      evalId,
      `${label}: posted for another evaluation id`,
    );
    const settled = JSON.parse(post.text);
    if ('expectedException' in testCase) {
      assert.equal(
        settled.__zuraffaException,
        true,
        `${label}: no exception marker in ${post.text}`,
      );
      assert.equal(
        settled.message,
        testCase.expectedException,
        `${label}: wrong exception message`,
      );
    } else {
      assert.deepEqual(
        settled,
        testCase.expected,
        `${label}: wrong settled value`,
      );
    }
    console.log(`OK   ${label}: ${post.text}`);
  } catch (error) {
    failures++;
    console.error(`FAIL ${label}: ${error.message}`);
  }
}

if (failures > 0) {
  console.error(`${failures} of ${cases.length} evaluation cases failed`);
  process.exitCode = 1;
}
