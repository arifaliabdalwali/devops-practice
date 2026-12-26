using DevOpsPractice.Api;

namespace DevOpsPractice.Tests;

public class PriceCalculatorTests
{
    [Fact]
    public void TotalWithTax_AddsTaxToPrice()
    {
        var total = PriceCalculator.TotalWithTax(100m, 0.15m);
        Assert.Equal(115m, total);
    }
}
