package com.joinin.gateway.service.contract;

public interface ReactionService {
    int retrievePostsAndCommentsReactionsCount(String identity);

    void likeAComment(String profileIdentity, String commentIdentity);

    void dislikeAComment(String profileIdentity, String commentIdentity);
}
