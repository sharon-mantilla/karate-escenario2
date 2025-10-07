package examples.petstore;

import com.intuit.karate.junit5.Karate;

class StoreRunner {

    @Karate.Test
    Karate testPedidos() {

        return Karate.run("petstore").relativeTo(getClass());
    }
}
