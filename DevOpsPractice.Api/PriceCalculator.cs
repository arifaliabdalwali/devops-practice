namespace DevOpsPractice.Api;

public static class PriceCalculator
{
    public static decimal TotalWithTax(decimal price, decimal taxRate)
        => price + (price * taxRate);
}
