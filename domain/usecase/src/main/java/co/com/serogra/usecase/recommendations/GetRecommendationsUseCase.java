package co.com.serogra.usecase.recommendations;

import co.com.serogra.model.recommendation.Recommendation;
import lombok.RequiredArgsConstructor;
import reactor.core.publisher.Flux;

@RequiredArgsConstructor
public class GetRecommendationsUseCase {

    public Flux<Recommendation> execute() {
        return Flux.just();
    }

}
