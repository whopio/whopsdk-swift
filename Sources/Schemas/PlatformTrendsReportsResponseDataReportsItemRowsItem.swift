import Foundation

public struct PlatformTrendsReportsResponseDataReportsItemRowsItem: Codable, Hashable, Sendable {
    public let accountCountry: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemAccountCountry>?
    /// Gross revenue per payment.
    public let aov: Nullable<Money>?
    /// Average age in months of the businesses that sold.
    public let avgBusinessAge: Nullable<Double>?
    /// Average age in years of the paying customers.
    public let avgCustomerAge: Nullable<Double>?
    /// Average age in years of those businesses' owners.
    public let avgOwnerAge: Nullable<Double>?
    public let businessAgeBand: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemBusinessAgeBand>?
    public let businessType: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemBusinessType>?
    /// Businesses with a paid payment.
    public let businesses: Nullable<Int>?
    /// Completed checkouts over checkouts, as a fraction.
    public let checkoutConversion: Nullable<Double>?
    /// Checkout sessions opened in the window, by the industry of the business selling.
    public let checkouts: Nullable<Int>?
    /// Of those checkouts, the ones that completed.
    public let completedCheckouts: Nullable<Int>?
    public let customerAgeBand: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemCustomerAgeBand>?
    public let customerCountry: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemCustomerCountry>?
    /// Distinct paying customers. A customer who pays in two groups counts in both.
    public let customers: Nullable<Int>?
    /// Paid sales, before refunds and fees, measured the way an account's gross revenue is.
    public let grossRevenue: Nullable<Money>?
    public let industryType: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemIndustryType>?
    /// Slug linking the row's `industry_type` with related industry types under other business types, such as trading courses and trading bots. Rides on `industry_type` rows.
    public let industryTypeGroup: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemIndustryTypeGroup>?
    /// The median paid volume per business that sold.
    public let medianGrossRevenue: Nullable<Money>?
    /// Businesses created in the window that also sold in it.
    public let newBusinesses: Nullable<Int>?
    /// Customers who joined Whop in the window and paid in it. A customer who pays in two groups counts in both.
    public let newCustomers: Nullable<Int>?
    public let orderValueBand: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemOrderValueBand>?
    public let ownerAgeBand: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemOwnerAgeBand>?
    /// The 10th percentile of paid volume per business that sold.
    public let p10GrossRevenue: Nullable<Money>?
    /// The 25th percentile of paid volume per business that sold.
    public let p25GrossRevenue: Nullable<Money>?
    /// The 75th percentile of paid volume per business that sold.
    public let p75GrossRevenue: Nullable<Money>?
    /// The 90th percentile of paid volume per business that sold.
    public let p90GrossRevenue: Nullable<Money>?
    /// Of those checkouts, the ones where a payment was submitted.
    public let paymentStarted: Nullable<Int>?
    /// Paid payments.
    public let payments: Nullable<Int>?
    public let paymentsPerCustomerBand: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemPaymentsPerCustomerBand>?
    public let productCategory: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemProductCategory>?
    /// Products with a paid payment.
    public let products: Nullable<Int>?
    public let productsPerBusinessBand: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemProductsPerBusinessBand>?
    /// Share of customers who paid more than once, as a fraction.
    public let repeatRate: Nullable<Double>?
    /// Market opportunity score from 0 to 100. It weighs business earnings, businesses above $1,000 per month, customer growth, competition, and newcomers.
    public let whopIndex: Nullable<Int>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accountCountry: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemAccountCountry>? = nil,
        aov: Nullable<Money>? = nil,
        avgBusinessAge: Nullable<Double>? = nil,
        avgCustomerAge: Nullable<Double>? = nil,
        avgOwnerAge: Nullable<Double>? = nil,
        businessAgeBand: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemBusinessAgeBand>? = nil,
        businessType: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemBusinessType>? = nil,
        businesses: Nullable<Int>? = nil,
        checkoutConversion: Nullable<Double>? = nil,
        checkouts: Nullable<Int>? = nil,
        completedCheckouts: Nullable<Int>? = nil,
        customerAgeBand: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemCustomerAgeBand>? = nil,
        customerCountry: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemCustomerCountry>? = nil,
        customers: Nullable<Int>? = nil,
        grossRevenue: Nullable<Money>? = nil,
        industryType: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemIndustryType>? = nil,
        industryTypeGroup: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemIndustryTypeGroup>? = nil,
        medianGrossRevenue: Nullable<Money>? = nil,
        newBusinesses: Nullable<Int>? = nil,
        newCustomers: Nullable<Int>? = nil,
        orderValueBand: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemOrderValueBand>? = nil,
        ownerAgeBand: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemOwnerAgeBand>? = nil,
        p10GrossRevenue: Nullable<Money>? = nil,
        p25GrossRevenue: Nullable<Money>? = nil,
        p75GrossRevenue: Nullable<Money>? = nil,
        p90GrossRevenue: Nullable<Money>? = nil,
        paymentStarted: Nullable<Int>? = nil,
        payments: Nullable<Int>? = nil,
        paymentsPerCustomerBand: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemPaymentsPerCustomerBand>? = nil,
        productCategory: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemProductCategory>? = nil,
        products: Nullable<Int>? = nil,
        productsPerBusinessBand: Nullable<PlatformTrendsReportsResponseDataReportsItemRowsItemProductsPerBusinessBand>? = nil,
        repeatRate: Nullable<Double>? = nil,
        whopIndex: Nullable<Int>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accountCountry = accountCountry
        self.aov = aov
        self.avgBusinessAge = avgBusinessAge
        self.avgCustomerAge = avgCustomerAge
        self.avgOwnerAge = avgOwnerAge
        self.businessAgeBand = businessAgeBand
        self.businessType = businessType
        self.businesses = businesses
        self.checkoutConversion = checkoutConversion
        self.checkouts = checkouts
        self.completedCheckouts = completedCheckouts
        self.customerAgeBand = customerAgeBand
        self.customerCountry = customerCountry
        self.customers = customers
        self.grossRevenue = grossRevenue
        self.industryType = industryType
        self.industryTypeGroup = industryTypeGroup
        self.medianGrossRevenue = medianGrossRevenue
        self.newBusinesses = newBusinesses
        self.newCustomers = newCustomers
        self.orderValueBand = orderValueBand
        self.ownerAgeBand = ownerAgeBand
        self.p10GrossRevenue = p10GrossRevenue
        self.p25GrossRevenue = p25GrossRevenue
        self.p75GrossRevenue = p75GrossRevenue
        self.p90GrossRevenue = p90GrossRevenue
        self.paymentStarted = paymentStarted
        self.payments = payments
        self.paymentsPerCustomerBand = paymentsPerCustomerBand
        self.productCategory = productCategory
        self.products = products
        self.productsPerBusinessBand = productsPerBusinessBand
        self.repeatRate = repeatRate
        self.whopIndex = whopIndex
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accountCountry = try container.decodeNullableIfPresent(PlatformTrendsReportsResponseDataReportsItemRowsItemAccountCountry.self, forKey: .accountCountry)
        self.aov = try container.decodeNullableIfPresent(Money.self, forKey: .aov)
        self.avgBusinessAge = try container.decodeNullableIfPresent(Double.self, forKey: .avgBusinessAge)
        self.avgCustomerAge = try container.decodeNullableIfPresent(Double.self, forKey: .avgCustomerAge)
        self.avgOwnerAge = try container.decodeNullableIfPresent(Double.self, forKey: .avgOwnerAge)
        self.businessAgeBand = try container.decodeNullableIfPresent(PlatformTrendsReportsResponseDataReportsItemRowsItemBusinessAgeBand.self, forKey: .businessAgeBand)
        self.businessType = try container.decodeNullableIfPresent(PlatformTrendsReportsResponseDataReportsItemRowsItemBusinessType.self, forKey: .businessType)
        self.businesses = try container.decodeNullableIfPresent(Int.self, forKey: .businesses)
        self.checkoutConversion = try container.decodeNullableIfPresent(Double.self, forKey: .checkoutConversion)
        self.checkouts = try container.decodeNullableIfPresent(Int.self, forKey: .checkouts)
        self.completedCheckouts = try container.decodeNullableIfPresent(Int.self, forKey: .completedCheckouts)
        self.customerAgeBand = try container.decodeNullableIfPresent(PlatformTrendsReportsResponseDataReportsItemRowsItemCustomerAgeBand.self, forKey: .customerAgeBand)
        self.customerCountry = try container.decodeNullableIfPresent(PlatformTrendsReportsResponseDataReportsItemRowsItemCustomerCountry.self, forKey: .customerCountry)
        self.customers = try container.decodeNullableIfPresent(Int.self, forKey: .customers)
        self.grossRevenue = try container.decodeNullableIfPresent(Money.self, forKey: .grossRevenue)
        self.industryType = try container.decodeNullableIfPresent(PlatformTrendsReportsResponseDataReportsItemRowsItemIndustryType.self, forKey: .industryType)
        self.industryTypeGroup = try container.decodeNullableIfPresent(PlatformTrendsReportsResponseDataReportsItemRowsItemIndustryTypeGroup.self, forKey: .industryTypeGroup)
        self.medianGrossRevenue = try container.decodeNullableIfPresent(Money.self, forKey: .medianGrossRevenue)
        self.newBusinesses = try container.decodeNullableIfPresent(Int.self, forKey: .newBusinesses)
        self.newCustomers = try container.decodeNullableIfPresent(Int.self, forKey: .newCustomers)
        self.orderValueBand = try container.decodeNullableIfPresent(PlatformTrendsReportsResponseDataReportsItemRowsItemOrderValueBand.self, forKey: .orderValueBand)
        self.ownerAgeBand = try container.decodeNullableIfPresent(PlatformTrendsReportsResponseDataReportsItemRowsItemOwnerAgeBand.self, forKey: .ownerAgeBand)
        self.p10GrossRevenue = try container.decodeNullableIfPresent(Money.self, forKey: .p10GrossRevenue)
        self.p25GrossRevenue = try container.decodeNullableIfPresent(Money.self, forKey: .p25GrossRevenue)
        self.p75GrossRevenue = try container.decodeNullableIfPresent(Money.self, forKey: .p75GrossRevenue)
        self.p90GrossRevenue = try container.decodeNullableIfPresent(Money.self, forKey: .p90GrossRevenue)
        self.paymentStarted = try container.decodeNullableIfPresent(Int.self, forKey: .paymentStarted)
        self.payments = try container.decodeNullableIfPresent(Int.self, forKey: .payments)
        self.paymentsPerCustomerBand = try container.decodeNullableIfPresent(PlatformTrendsReportsResponseDataReportsItemRowsItemPaymentsPerCustomerBand.self, forKey: .paymentsPerCustomerBand)
        self.productCategory = try container.decodeNullableIfPresent(PlatformTrendsReportsResponseDataReportsItemRowsItemProductCategory.self, forKey: .productCategory)
        self.products = try container.decodeNullableIfPresent(Int.self, forKey: .products)
        self.productsPerBusinessBand = try container.decodeNullableIfPresent(PlatformTrendsReportsResponseDataReportsItemRowsItemProductsPerBusinessBand.self, forKey: .productsPerBusinessBand)
        self.repeatRate = try container.decodeNullableIfPresent(Double.self, forKey: .repeatRate)
        self.whopIndex = try container.decodeNullableIfPresent(Int.self, forKey: .whopIndex)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.accountCountry, forKey: .accountCountry)
        try container.encodeNullableIfPresent(self.aov, forKey: .aov)
        try container.encodeNullableIfPresent(self.avgBusinessAge, forKey: .avgBusinessAge)
        try container.encodeNullableIfPresent(self.avgCustomerAge, forKey: .avgCustomerAge)
        try container.encodeNullableIfPresent(self.avgOwnerAge, forKey: .avgOwnerAge)
        try container.encodeNullableIfPresent(self.businessAgeBand, forKey: .businessAgeBand)
        try container.encodeNullableIfPresent(self.businessType, forKey: .businessType)
        try container.encodeNullableIfPresent(self.businesses, forKey: .businesses)
        try container.encodeNullableIfPresent(self.checkoutConversion, forKey: .checkoutConversion)
        try container.encodeNullableIfPresent(self.checkouts, forKey: .checkouts)
        try container.encodeNullableIfPresent(self.completedCheckouts, forKey: .completedCheckouts)
        try container.encodeNullableIfPresent(self.customerAgeBand, forKey: .customerAgeBand)
        try container.encodeNullableIfPresent(self.customerCountry, forKey: .customerCountry)
        try container.encodeNullableIfPresent(self.customers, forKey: .customers)
        try container.encodeNullableIfPresent(self.grossRevenue, forKey: .grossRevenue)
        try container.encodeNullableIfPresent(self.industryType, forKey: .industryType)
        try container.encodeNullableIfPresent(self.industryTypeGroup, forKey: .industryTypeGroup)
        try container.encodeNullableIfPresent(self.medianGrossRevenue, forKey: .medianGrossRevenue)
        try container.encodeNullableIfPresent(self.newBusinesses, forKey: .newBusinesses)
        try container.encodeNullableIfPresent(self.newCustomers, forKey: .newCustomers)
        try container.encodeNullableIfPresent(self.orderValueBand, forKey: .orderValueBand)
        try container.encodeNullableIfPresent(self.ownerAgeBand, forKey: .ownerAgeBand)
        try container.encodeNullableIfPresent(self.p10GrossRevenue, forKey: .p10GrossRevenue)
        try container.encodeNullableIfPresent(self.p25GrossRevenue, forKey: .p25GrossRevenue)
        try container.encodeNullableIfPresent(self.p75GrossRevenue, forKey: .p75GrossRevenue)
        try container.encodeNullableIfPresent(self.p90GrossRevenue, forKey: .p90GrossRevenue)
        try container.encodeNullableIfPresent(self.paymentStarted, forKey: .paymentStarted)
        try container.encodeNullableIfPresent(self.payments, forKey: .payments)
        try container.encodeNullableIfPresent(self.paymentsPerCustomerBand, forKey: .paymentsPerCustomerBand)
        try container.encodeNullableIfPresent(self.productCategory, forKey: .productCategory)
        try container.encodeNullableIfPresent(self.products, forKey: .products)
        try container.encodeNullableIfPresent(self.productsPerBusinessBand, forKey: .productsPerBusinessBand)
        try container.encodeNullableIfPresent(self.repeatRate, forKey: .repeatRate)
        try container.encodeNullableIfPresent(self.whopIndex, forKey: .whopIndex)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accountCountry = "account_country"
        case aov
        case avgBusinessAge = "avg_business_age"
        case avgCustomerAge = "avg_customer_age"
        case avgOwnerAge = "avg_owner_age"
        case businessAgeBand = "business_age_band"
        case businessType = "business_type"
        case businesses
        case checkoutConversion = "checkout_conversion"
        case checkouts
        case completedCheckouts = "completed_checkouts"
        case customerAgeBand = "customer_age_band"
        case customerCountry = "customer_country"
        case customers
        case grossRevenue = "gross_revenue"
        case industryType = "industry_type"
        case industryTypeGroup = "industry_type_group"
        case medianGrossRevenue = "median_gross_revenue"
        case newBusinesses = "new_businesses"
        case newCustomers = "new_customers"
        case orderValueBand = "order_value_band"
        case ownerAgeBand = "owner_age_band"
        case p10GrossRevenue = "p10_gross_revenue"
        case p25GrossRevenue = "p25_gross_revenue"
        case p75GrossRevenue = "p75_gross_revenue"
        case p90GrossRevenue = "p90_gross_revenue"
        case paymentStarted = "payment_started"
        case payments
        case paymentsPerCustomerBand = "payments_per_customer_band"
        case productCategory = "product_category"
        case products
        case productsPerBusinessBand = "products_per_business_band"
        case repeatRate = "repeat_rate"
        case whopIndex = "whop_index"
    }
}