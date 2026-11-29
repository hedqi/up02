using BookStore.Models;

namespace BookStore.HelpModels;

public class OrderDisplayItem
{
    public int Id { get; set; }
    public string IdForGet { get; set; }
    public string StatusName { get; set; }
    public string PickupAddress { get; set; }
    public string DateOrder { get; set; }
    public string DateDelivery { get; set; }

    public OrderDisplayItem(Order order)
    {
        Id = order.Id;
        IdForGet = order.IdForGet?.ToString() ?? "Не указан";
        StatusName = order.IdStatusOrderNavigation?.Name ?? "Не указан";
        DateOrder = order.DateOrder?.ToString("dd.MM.yyyy") ?? "Не указана";
        DateDelivery = order.DateDelivery?.ToString("dd.MM.yyyy") ?? "Не указана";
        PickupAddress = GetPickupAddress(order.IdPickupPointNavigation);
    }
    
    private string GetPickupAddress(PickupPoint? pickupPoint)
    {
        if (pickupPoint == null)
            return "Не указан";

        List<string> addressParts = new();

        if (pickupPoint.PostalCode.HasValue)
            addressParts.Add(pickupPoint.PostalCode.Value.ToString());

        var cityName = pickupPoint.IdStreetNavigation?.IdCityNavigation?.Name;
        if (!string.IsNullOrWhiteSpace(cityName))
            addressParts.Add(cityName);

        var streetName = pickupPoint.IdStreetNavigation?.Name;
        if (!string.IsNullOrWhiteSpace(streetName))
            addressParts.Add(streetName);

        if (pickupPoint.HouseNumber.HasValue)
            addressParts.Add($"д. {pickupPoint.HouseNumber}");

        return string.Join(", ", addressParts);
    }
}