package co.com.serogra.model.recommendation;
import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder(toBuilder = true)
public class Recommendation {

    private String productId;
    private String region;
    private String productName;

}
