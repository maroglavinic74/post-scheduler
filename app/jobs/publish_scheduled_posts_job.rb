class PublishScheduledPostsJob < ApplicationJob
  queue_as :default

  def perform
    now_published = Post.where("published_at IS NOT NULL AND published_at <= ?", Time.current)
    scheduled_count = Post.scheduled.count
    
    Rails.logger.info "Scheduled posts check: #{scheduled_count} still scheduled, #{now_published.count} published"
    
  end
end
