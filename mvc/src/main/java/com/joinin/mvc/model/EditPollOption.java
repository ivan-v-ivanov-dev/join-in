package com.joinin.mvc.model;

import lombok.*;

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@ToString
public class EditPollOption {
    private String optionIdentity;
    private String optionText;
}