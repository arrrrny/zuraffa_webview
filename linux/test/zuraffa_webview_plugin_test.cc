#include <flutter_linux/flutter_linux.h>
#include <gmock/gmock.h>
#include <gtest/gtest.h>

#include "include/zuraffa_webview/zuraffa_webview_plugin.h"
#include "webview_host.h"
#include "zuraffa_webview_plugin_private.h"

#include <algorithm>
#include <set>
#include <string>
#include <vector>

// This demonstrates a simple unit test of the C portion of this plugin's
// implementation.
//
// Once you have built the plugin's example app, you can run these tests
// from the command line. For instance, for an x64 debug build, run
// $ build/linux/x64/debug/plugins/zuraffa_webview/zuraffa_webview_test

namespace zuraffa_webview {
namespace test {

TEST(ZuraffaWebviewPlugin, GetPlatformVersion) {
  g_autofree gchar* result = zuraffa_webview_plugin_get_platform_version();
  ASSERT_NE(result, nullptr);
  // The full string varies, so just validate that it has the right format.
  EXPECT_THAT(result, testing::StartsWith("Linux "));
}

TEST(WebViewHost, DeclaresEveryServedOperationOnce) {
  const std::vector<std::string> operations = WebViewHostOperations();
  const std::set<std::string> unique(operations.begin(), operations.end());
  EXPECT_EQ(unique.size(), operations.size());
  EXPECT_NE(unique.find("createView"), unique.end());
  EXPECT_NE(unique.find("readNavigationState"), unique.end());
  EXPECT_NE(unique.find("evaluateJavaScript"), unique.end());
}

TEST(WebViewHost, DeclaresExactlyTheDartDescriptor) {
  // The descriptor lives in
  // lib/src/data/platforms/linux/linux_webview_adapter.dart; the Dart drift
  // test reads this registry, and this test pins the registry's size so a
  // one-sided edit fails on both sides.
  EXPECT_EQ(WebViewHostOperations().size(), 25u);
}

}  // namespace test
}  // namespace zuraffa_webview
