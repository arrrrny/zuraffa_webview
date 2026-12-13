#include <flutter_linux/flutter_linux.h>
#include <gmock/gmock.h>
#include <gtest/gtest.h>

#include "include/zuraffa_webview/zuraffa_webview_plugin.h"
#include "zuraffa_webview_plugin_private.h"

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

}  // namespace test
}  // namespace zuraffa_webview
