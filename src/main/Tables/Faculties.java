import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import lombok.*;

import java.math.BigDecimal;

@Data
@AllArgsConstructor
@Builder
@Entity
@NoArgsConstructor
public class Faculties {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private long id;

    @NonNull
    @DecimalMin(value = "0.00")
    private BigDecimal financing = BigDecimal.ZERO;

    @NonNull
    @Size(max = 10)
    private String name;
}