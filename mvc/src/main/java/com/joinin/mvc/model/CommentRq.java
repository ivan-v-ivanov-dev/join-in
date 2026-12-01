package com.joinin.mvc.model;

import jakarta.validation.constraints.NotBlank;
import lombok.*;

@Getter
@Setter
@ToString
@NoArgsConstructor
@AllArgsConstructor
public class CommentRq {

    @NotBlank(message = "Comment cannot be empty")
    private String content;
}
