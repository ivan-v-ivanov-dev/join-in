package com.joinin.gateway.configuration;

import org.apache.kafka.clients.admin.NewTopic;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.kafka.config.TopicBuilder;

@Configuration
public class DeleteAPostTopic {

    @Value("${spring.kafka.topic.delete-a-post}")
    private String deleteAPostTopic;
    @Value("${spring.kafka.partitions}")
    private int partitions;
    @Value("${spring.kafka.replicas}")
    private int replicas;

    @Bean
    NewTopic deleteAPost() {
        return TopicBuilder
                .name(deleteAPostTopic)
                .partitions(partitions)
                .replicas(replicas)
                .build();
    }
}
