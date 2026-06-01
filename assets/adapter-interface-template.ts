export type AdapterCapability =
  | "validateCredentials"
  | "searchProducts"
  | "importProduct"
  | "submitFulfillment"
  | "getFulfillmentStatus"
  | "quoteRates"
  | "buyLabel"
  | "getTracking"
  | "exportAccountingBatch";

export interface AdapterContext {
  tenantId: string;
  storeId?: string;
  provider: string;
  requestId: string;
}

export interface CredentialValidationResult {
  ok: boolean;
  message?: string;
  redactedAccountRef?: string;
}

export interface SupplierProduct {
  supplierProductId: string;
  title: string;
  description?: string;
  imageUrls: string[];
  variants: SupplierVariant[];
}

export interface SupplierVariant {
  supplierVariantId: string;
  sku?: string;
  title: string;
  costMinor: number;
  currency: string;
  available: boolean;
}

export interface FulfillmentRequest {
  orderId: string;
  orderItemIds: string[];
  shipTo: {
    name: string;
    address1: string;
    address2?: string;
    city: string;
    region?: string;
    postalCode: string;
    countryCode: string;
    phone?: string;
  };
}

export interface FulfillmentResult {
  externalOrderId?: string;
  status: "submitted" | "manual_required" | "failed";
  retryable: boolean;
  message?: string;
}

export interface SupplierAdapter {
  provider: string;
  capabilities: AdapterCapability[];
  validateCredentials(context: AdapterContext): Promise<CredentialValidationResult>;
  searchProducts?(context: AdapterContext, query: string): Promise<SupplierProduct[]>;
  submitFulfillment(context: AdapterContext, request: FulfillmentRequest): Promise<FulfillmentResult>;
  getFulfillmentStatus?(context: AdapterContext, externalOrderId: string): Promise<FulfillmentResult>;
}

export interface ShippingRateRequest {
  orderId: string;
  parcel: {
    weightGrams: number;
    lengthCm?: number;
    widthCm?: number;
    heightCm?: number;
  };
}

export interface ShippingRate {
  serviceLevel: string;
  amountMinor: number;
  currency: string;
  estimatedDays?: number;
  providerRateId: string;
}

export interface LabelPurchaseResult {
  labelUrl: string;
  trackingNumber: string;
  trackingUrl?: string;
  carrier?: string;
}

export interface ShippingAdapter {
  provider: string;
  validateCredentials(context: AdapterContext): Promise<CredentialValidationResult>;
  quoteRates(context: AdapterContext, request: ShippingRateRequest): Promise<ShippingRate[]>;
  buyLabel(context: AdapterContext, providerRateId: string): Promise<LabelPurchaseResult>;
  getTracking?(context: AdapterContext, trackingNumber: string): Promise<TrackingResult>;
}

export interface TrackingResult {
  trackingNumber: string;
  status: "pre_transit" | "in_transit" | "delivered" | "exception" | "unknown";
  events: Array<{
    occurredAt: string;
    status: string;
    message: string;
    location?: string;
  }>;
}

export interface AccountingExportBatch {
  periodStart: string;
  periodEnd: string;
  orderIds: string[];
}

export interface AccountingExportResult {
  status: "exported" | "manual_required" | "failed";
  externalBatchId?: string;
  fileUrl?: string;
  retryable: boolean;
  message?: string;
}

export interface AccountingAdapter {
  provider: string;
  validateCredentials(context: AdapterContext): Promise<CredentialValidationResult>;
  exportBatch(context: AdapterContext, batch: AccountingExportBatch): Promise<AccountingExportResult>;
}
