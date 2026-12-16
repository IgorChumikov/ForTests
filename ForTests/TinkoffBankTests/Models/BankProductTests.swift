import Testing
@testable import TinkoffBank

struct BankProductTests {
  @Test(arguments: [
    (price: 750, oldPrice: Int?.some(1000), discount: Int?.some(25)),
    (price: 1000, oldPrice: Int?.some(1000), discount: Int?.none),
    (price: 500, oldPrice: Int?.none, discount: Int?.none),
  ])
  func discountIsCalculatedFromOldPrice(price: Int, oldPrice: Int?, discount: Int?) {
    // Given
    let sut = BankProduct(name: "Товар", seller: "Магазин", price: price, oldPrice: oldPrice, symbol: "gift")

    // Then
    #expect(sut.discount == discount)
  }
}
