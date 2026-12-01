package com.joinin.gateway.configuration;

import org.apache.kafka.clients.admin.NewTopic;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.kafka.config.TopicBuilder;

@Configuration
public class AngryAPostTopic {

    @Value("${spring.kafka.topic.angry-a-post}")
    private String angryAPostTopic;
    @Value("${spring.kafka.partitions}")
    private int partitions;
    @Value("${spring.kafka.replicas}")
    private int replicas;

    @Bean
    NewTopic angryAPost() {
        return TopicBuilder
                .name(angryAPostTopic)
                .partitions(partitions)
                .replicas(replicas)
                .build();
    }
}
