package com.joinin.gateway.configuration;

import org.apache.kafka.clients.admin.NewTopic;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.kafka.config.TopicBuilder;

@Configuration
public class EditAPostTopic {

    @Value("${spring.kafka.topic.edit-a-post}")
    private String editAPostTopic;
    @Value("${spring.kafka.partitions}")
    private int partitions;
    @Value("${spring.kafka.replicas}")
    private int replicas;

    @Bean
    NewTopic editAPost() {
        return TopicBuilder
                .name(editAPostTopic)
                .partitions(partitions)
                .replicas(replicas)
                .build();
    }
}
