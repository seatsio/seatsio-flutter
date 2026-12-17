import 'package:seatsio_flutter/seatsio_flutter.dart';
import 'package:flutter/material.dart';

class LargeTheatreMaximal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    final priceFormatter = (num price) => "€${price.toStringAsFixed(2)}";

    // ignore: unused_local_variable
    final multiLevelPricing = Pricing (
      prices: [

        Price.forObjects(
          objects: ["Arena-1-11", "Arena-1-12"],
          ticketTypes: [
            TicketType(ticketType: "adult", price: 30, originalPrice: 50),
            TicketType(ticketType: "child", price: 20, label: "For children"),
          ],
        ),
        Price.forCategory(
          category: "Stalls",
          ticketTypes: [
            TicketType(ticketType: "adult", price: 40),
            TicketType(ticketType: "child", price: 30, label: "For children"),
            TicketType(ticketType: "65+", price: 25, label: "For senior citizens"),
          ],
        ),
        Price.forCategory(category: "3", price: 50),
      ],
      showSectionPricingOverlay: true
    );

    final simplePricing = Pricing(
        prices: [
          Price.forCategory(category: 1, price: 30, originalPrice: 40),
          Price.forCategory(category: "2", price: 40),
          Price.forCategory(category: "3", price: 50),
        ],
        allFeesIncluded: false,
        priceFormatter: priceFormatter
    );

    final popoverInfo = (SeatsioObject object) => "something [b]something[/b] ${object.label}";

    final onChartRendered = () => print("Chart rendered");
    final onChartRenderingFailed = () => print("Chart rendering failed");
    final onChartRerenderingStarted = () => print("Chart rerendering started");
    final onObjectClicked = (SeatsioObject object) => print("object clicked - ${object.label}");
    final onObjectSelected = (SeatsioObject object, SelectedTicketType? ticketType) =>
        print("object selected - ${object.label} - ${ticketType?.price}");
    final onObjectDeselected = (SeatsioObject object, SelectedTicketType? deselectedTicketType) =>
        print("object deselected - ${object.label} - ${deselectedTicketType?.price}");
    final onObjectStatusChanged = (SeatsioObject object) => print("object status changed - ${object.label}");
    final onSelectedObjectUnavailable = (SeatsioObject object) => print("selected object unavailable - ${object.label}");
    final onSessionInitialized =
        (HoldToken token) => print("session initialized - ${token.token} - ${token.expiresAt}");
    final onHoldCallsInProgress = () => print("hold calls in progress");
    final onHoldCallsComplete = () => print("hold calls complete");
    final onHoldSucceeded = (List<SeatsioObject> objects, List<SelectedTicketType>? ticketTypes) =>
        print("hold succeeded - ${objects.map((e) => e.label)} - ${ticketTypes?.map((e) => e.price)}");
    final onHoldFailed = (List<SeatsioObject> objects, List<SelectedTicketType>? ticketTypes) =>
        print("hold failed - ${objects.map((e) => e.label)} - ${ticketTypes?.map((e) => e.price)}");
    final onHoldTokenExpired = () => print("hold token expired");
    final onReleaseHoldSucceeded = (List<SeatsioObject> objects, List<SelectedTicketType>? ticketTypes) =>
        print("release hold succeeded - ${objects.map((e) => e.label)} - ${ticketTypes?.map((e) => e.price)}");
    final onReleaseHoldFailed = (List<SeatsioObject> objects, List<SelectedTicketType>? ticketTypes) =>
        print("release hold failed - ${objects.map((e) => e.label)} - ${ticketTypes?.map((e) => e.price)}");
    final onSelectionValid = () => print("selection valid");
    final onSelectionInvalid = (List<String> violations) => print("selection invalid: ${violations}");
    final onFilteredCategoriesChanged = (List<SeatsioCategory> categories) =>
        print("filtered categories changed: ${categories.map((c) => c.label)}");

    return Scaffold(
        appBar: AppBar(title: Text("Large Theatre - plenty of config")),
        body: SeatsioSeatingChart(
          config: SeatingChartConfig((b) =>
          b
            ..workspaceKey = "publicDemoKey"
            ..events = ["largeTheatreEvent"]
            ..pricing.replace(simplePricing)
          // ..selectedObjects = ['Circle P-1-12', 'Circle P-1-11', 'Circle P-1-10']
            ..selectionValidators = [
              NoOrphanSeats(ignoreCategories: true, mode: NoOrphanSeatsMode.strict, highlight: true),
              ConsecutiveSeats(),
              // MinimumSelectedPlaces(4)
            ]
          //..maxSelectedObjects = MaxSelectedObjects.total(4)
          //..maxSelectedObjects = MaxSelectedObjects.rules([
          //  MaxSelectedObjectsRule.perTicketType(ticketType: "adult", quantity: 2),
          // MaxSelectedObjectsRule.perTicketType(ticketType: "child", quantity: 2),
          // MaxSelectedObjectsRule.total(3)
          // ])

          // ..numberOfPlacesToSelect = 2
            ..multiSelectEnabled = true
            ..objectPopover.replace(ObjectPopover((b) =>
            b
              ..showAvailability = false
              ..showCategory = false
              ..showLabel = true
              ..showPricing = false
              ..showUnavailableNotice = true
              ..stylizedLabel = true
              ..confirmSelection = 'auto'
              ..confirmTicketTypeSelection = false))
            ..popoverInfo = popoverInfo
          // ..language = 'nl'
            ..messages = {
              "STAGE": "Stage",
            }
            ..categoryFilter.replace(CategoryFilter((b) =>
            b
              ..enabled = true
              ..multiSelect = true
              ..sortBy = CategoryFilterSortBy.price))
          //..availableCategories = ["Stalls"]
          //..unavailableCategories = ["Stalls"]
          //..filteredCategories = ["Stalls"]
          // ..channels = ["channel1", "channel2"]
          // ..objectColor = "function(object, defaultColor, extraConfig) { return object.label.startsWith('A') ? 'green' : 'blue'; }"
          // ..sectionColor = "function(object, defaultColor, extraConfig) { return 'red' ; }"
          // ..objectLabel = "function(object, defaultLabel, extraConfig) { return object.label + ' (' + object.status + ')'; }"
          // ..objectIcon = "function(object, defaultIcon, extraConfig) { return 'star' }"
            ..showSectionContents = ShowSectionContents.onlyAfterZoom
            ..isObjectVisible = "function() { return true }"
            ..showSeatLabels = true
            ..session = Session.cont
          // ..holdToken = "someHoldToken"
          //..holdOnSelectForGAs = true
          // ..showMinimap = false
          //..loading = "<div style=\"width: 100%; height: 100%; background-color: red;\">Loading...</div>"
            ..showLegend = true
            ..colorScheme = SeatsioColorScheme.dark
            ..legend.replace(LegendConfig((b) =>
            b
              ..hideNonSelectableCategories = true
              ..hideUnavailableLegendItem = true
              ..hidePricing = false
              ..hideCategoryName = true))
            ..onChartRendered = onChartRendered
            ..onChartRenderingFailed = onChartRenderingFailed
            ..onChartRerenderingStarted = onChartRerenderingStarted
            ..onObjectClicked = onObjectClicked
            ..onObjectSelected = onObjectSelected
            ..onObjectDeselected = onObjectDeselected
            ..onObjectStatusChanged = onObjectStatusChanged
            ..onSelectedObjectUnavailable = onSelectedObjectUnavailable
            ..onSessionInitialized = onSessionInitialized
            ..onHoldCallsInProgress = onHoldCallsInProgress
            ..onHoldCallsComplete = onHoldCallsComplete
            ..onHoldSucceeded = onHoldSucceeded
            ..onHoldFailed = onHoldFailed
            ..onHoldTokenExpired = onHoldTokenExpired
            ..onReleaseHoldSucceeded = onReleaseHoldSucceeded
            ..onReleaseHoldFailed = onReleaseHoldFailed
            ..onSelectionValid = onSelectionValid
            ..onSelectionInvalid = onSelectionInvalid
          //..extraConfig = { "foo": "green" }
          //..objectColor = "function(object, defaultColor, extraConfig) { return extraConfig.foo; }"
            ..onFilteredCategoriesChanged = onFilteredCategoriesChanged),
        ));
  }
}
