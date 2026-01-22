package com.example.userservice.dto;

import java.time.LocalDate;
import java.time.LocalDateTime;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class PaymentCardResponseDTO {
  private Long id;
  private Long userId;
  private String number;
  private String holder;
  private LocalDate expirationDate;
  private Boolean active;
  private LocalDateTime createdAt;
  private LocalDateTime updatedAt;
}
