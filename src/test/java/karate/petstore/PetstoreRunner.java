package karate.petstore;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import com.intuit.karate.junit5.Karate;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class PetstoreRunner {

    //    @Karate.Test
//    Karate testInventory() {
//        return Karate.run("inventory.feature").relativeTo(getClass());
//    }
    @Test
    void testParallel() {
        Results results = Runner.path("classpath:karate/petstore").tags("~@skipme").parallel(5);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }
}
