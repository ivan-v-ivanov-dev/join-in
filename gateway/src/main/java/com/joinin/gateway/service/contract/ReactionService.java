package com.joinin.gateway.service.contract;

public interface ReactionService {
    int retrievePostsAndCommentsReactionsCount(String identity);

    void likeAPost(String profileIdentity, String postIdentity);

    void dislikeAPost(String profileIdentity, String postIdentity);

    void hahaAPost(String profileIdentity, String postIdentity);

    void angryAPost(String profileIdentity, String postIdentity);

    void likeAComment(String profileIdentity, String commentIdentity);

    void dislikeAComment(String profileIdentity, String commentIdentity);
}
