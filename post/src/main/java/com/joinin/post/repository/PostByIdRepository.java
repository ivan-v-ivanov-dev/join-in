package com.joinin.post.repository;

import com.joinin.post.model.PostByIdEntity;
import org.springframework.data.cassandra.repository.CassandraRepository;
import org.springframework.data.cassandra.repository.Query;

import java.util.Optional;

public interface PostByIdRepository extends CassandraRepository<PostByIdEntity, String> {

    @Query("""
            SELECT *
            FROM posts_by_identity
            WHERE post_identity = ?0
            """)
    Optional<PostByIdEntity> findByPostIdentity(String postIdentity);
}
