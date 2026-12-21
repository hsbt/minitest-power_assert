require "minitest/power_assert/version"

require 'minitest'
require 'power_assert'

module Minitest
  module PowerAssert
    module Assertions
      def assert(test = nil, msg = nil, &block)
        if block_given?
          test, msg = ::PowerAssert.start(block, assertion_method: __callee__) do |pa|
            [pa.yield, pa.extend(ContextExtension)]
          end
          super(test, msg)
        else
          super
        end
      end

      def refute(test = nil, msg = nil, &block)
        if block_given?
          test, msg = ::PowerAssert.start(block, assertion_method: __callee__) do |pa|
            [pa.yield, pa.extend(ContextExtension)]
          end
          super(test, msg)
        else
          super
        end
      end


      module ContextExtension
        def to_s
          message
        end
      end
      private_constant :ContextExtension

    end
  end

  class Test
    include PowerAssert::Assertions
  end
end
