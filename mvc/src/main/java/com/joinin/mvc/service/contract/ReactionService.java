package com.joinin.mvc.service.contract;

public interface ReactionService {
    int retrieveReactionsCount(String identity);

    void likeComment(String profileIdentity, String commentIdentity);

    void dislikeComment(String profileIdentity, String commentIdentity);
}
