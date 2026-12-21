require "test_helper"

module Admin
  class InterfaceTest < ActionDispatch::IntegrationTest
    test "the conversation filter offers a direct way back to the list" do
      get admin_conversations_path, params: { agent_name: "no-such-test-agent" }

      assert_response :success
      assert_select "link[href='/jt16/components/jt16.css']", count: 1
      assert_select "link[href='/jt16/interface.css']", count: 1
      assert_select "nav[aria-label='Admin'] a[aria-current='page']", text: "Conversations"
      assert_select ".jt-empty a[href=?]", admin_conversations_path, text: "Clear filters"

      get admin_conversations_path
      assert_response :success
      assert_select ".jt-empty", count: 0
      assert_select "#conversations > div", minimum: 1
    end

    test "the public example identifies its sample and links to the dashboard" do
      get root_path

      assert_response :success
      assert_select "link[href='/jt16/interface.css']", count: 1
      assert_select "p", text: "Sample idea capture"
      assert_select "a[href=?]", admin_root_path, text: "Open demo cockpit"
    end
  end
end
