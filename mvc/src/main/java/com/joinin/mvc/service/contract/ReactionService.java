package com.joinin.mvc.service.contract;

public interface ReactionService {
    int retrieveReactionsCount(String identity);

    void likeAPost(String profileIdentity, String postIdentity);

    void dislikeAPost(String profileIdentity, String postIdentity);

    void hahaAPost(String profileIdentity, String postIdentity);

    void angryAPost(String profileIdentity, String postIdentity);

    void likeComment(String profileIdentity, String commentIdentity);

    void dislikeComment(String profileIdentity, String commentIdentity);
}
