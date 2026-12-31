# frozen_string_literal: true

require 'helper'

module Nanoc
  module Bluecloth
    class FilterTest < Minitest::Test
      def test_filter
        filter = Nanoc::Bluecloth::Filter.new

        result = filter.setup_and_run('> Quote')

        assert_match %r{<blockquote>\s*<p>Quote</p>\s*</blockquote>}, result
      end
    end
  end
end
