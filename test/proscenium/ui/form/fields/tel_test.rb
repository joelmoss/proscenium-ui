# frozen_string_literal: true

require 'test_helper'
require 'open3'

describe Proscenium::UI::Form::Fields::Tel do
  # In a fresh process, as this one may already have loaded the field. An app without phonelib and
  # countries must be able to eager load everything else.
  it 'is left out of eager loading, so phonelib is not loaded' do
    script = <<~RUBY
      require 'rails'
      require 'action_controller/railtie'
      require 'proscenium/ui'
      Proscenium::UI::LOADER.eager_load
      print Proscenium::UI::Form::Fields.autoload?(:Tel).present?,
            $LOADED_FEATURES.grep(/phonelib/).any?
    RUBY
    output, status = Open3.capture2e(RbConfig.ruby, '-e', script)

    assert_predicate status, :success?, output
    assert_equal 'truefalse', output
  end
end
