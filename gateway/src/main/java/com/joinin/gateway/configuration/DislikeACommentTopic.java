package com.joinin.gateway.configuration;

import org.apache.kafka.clients.admin.NewTopic;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.kafka.config.TopicBuilder;

@Configuration
public class DislikeACommentTopic {

    @Value("${spring.kafka.topic.dislike-a-comment}")
    private String dislikeACommentTopic;
    @Value("${spring.kafka.partitions}")
    private int partitions;
    @Value("${spring.kafka.replicas}")
    private int replicas;

    @Bean
    NewTopic dislikeAComment() {
        return TopicBuilder
                .name(dislikeACommentTopic)
                .partitions(partitions)
                .replicas(replicas)
                .build();
    }
}
