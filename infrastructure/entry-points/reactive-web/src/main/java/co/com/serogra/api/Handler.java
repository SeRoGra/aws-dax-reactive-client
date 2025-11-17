package co.com.serogra.api;

import co.com.serogra.usecase.recommendations.GetRecommendationsUseCase;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import org.springframework.web.reactive.function.server.ServerRequest;
import org.springframework.web.reactive.function.server.ServerResponse;
import reactor.core.publisher.Mono;

@Component
@RequiredArgsConstructor
@Slf4j
public class Handler {

    private final GetRecommendationsUseCase getRecommendationsUseCase;

    public Mono<ServerResponse> getRecommendations(ServerRequest serverRequest) {
        return ServerResponse.ok()
                .body(getRecommendationsUseCase.execute(), String.class);
    }
}
