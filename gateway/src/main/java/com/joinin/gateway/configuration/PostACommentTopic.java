package com.joinin.gateway.configuration;

import org.apache.kafka.clients.admin.NewTopic;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.kafka.config.TopicBuilder;

@Configuration
public class PostACommentTopic {
    @Value("${spring.kafka.topic.post-a-comment}")
    private String postACommentTopic;
    @Value("${spring.kafka.partitions}")
    private int partitions;
    @Value("${spring.kafka.replicas}")
    private int replicas;

    @Bean
    NewTopic postAComment() {
        return TopicBuilder
                .name(postACommentTopic)
                .partitions(partitions)
                .replicas(replicas)
                .build();
    }
}
