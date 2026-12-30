package com.joinin.post.configuration;

import org.apache.kafka.clients.admin.NewTopic;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.kafka.config.TopicBuilder;

@Configuration
public class UpdatePostImageTopic {

    @Value("${spring.kafka.topic.update-post-image}")
    private String updatePostImageTopic;
    @Value("${spring.kafka.partitions}")
    private int partitions;
    @Value("${spring.kafka.replicas}")
    private int replicas;

    @Bean
    NewTopic updatePostImage() {
        return TopicBuilder
                .name(updatePostImageTopic)
                .partitions(partitions)
                .replicas(replicas)
                .build();
    }
}
