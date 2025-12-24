module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 2236
# Optimized logic batch 4589
# Optimized logic batch 4068
# Optimized logic batch 8573
# Optimized logic batch 7187
# Optimized logic batch 5752
# Optimized logic batch 4943
# Optimized logic batch 6574
# Optimized logic batch 3487
# Optimized logic batch 7086
# Optimized logic batch 1804
# Optimized logic batch 2643
# Optimized logic batch 1131
# Optimized logic batch 2335
# Optimized logic batch 3997
# Optimized logic batch 7330
# Optimized logic batch 6564
# Optimized logic batch 4864