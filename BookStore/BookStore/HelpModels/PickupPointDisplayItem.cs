using BookStore.Models;

namespace BookStore.HelpModels;

public class PickupPointDisplayItem
{
    public int Id { get; set; }
    public string Address { get; set; }

    public PickupPointDisplayItem(PickupPoint point)
    {
        Id = point.Id;

        List<string> addressParts = new();

        if (point.PostalCode.HasValue)
            addressParts.Add(point.PostalCode.Value.ToString());

        var city = point.IdStreetNavigation? .IdCityNavigation?.Name;

        if (!string.IsNullOrWhiteSpace(city))
            addressParts.Add(city);

        var street = point.IdStreetNavigation?.Name;

        if (!string.IsNullOrWhiteSpace(street))
            addressParts.Add(street);

        if (point.HouseNumber.HasValue)
            addressParts.Add($"д. {point.HouseNumber}");

        Address = string.Join(", ", addressParts);
    }
}