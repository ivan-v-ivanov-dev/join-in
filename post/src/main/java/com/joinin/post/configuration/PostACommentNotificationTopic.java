package com.joinin.post.configuration;

import org.apache.kafka.clients.admin.NewTopic;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.kafka.config.TopicBuilder;

@Configuration
public class PostACommentNotificationTopic {

    @Value("${spring.kafka.topic.post-a-comment-notification}")
    private String postACommentNotificationTopic;
    @Value("${spring.kafka.partitions}")
    private int partitions;
    @Value("${spring.kafka.replicas}")
    private int replicas;

    @Bean
    NewTopic postACommentNotification() {
        return TopicBuilder
                .name(postACommentNotificationTopic)
                .partitions(partitions)
                .replicas(replicas)
                .build();
    }
}
