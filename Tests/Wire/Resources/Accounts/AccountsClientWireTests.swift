import Foundation
import Testing
import WhopSDK

@Suite("AccountsClient Wire Tests") struct AccountsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "ads_spend_usd": 0,
                      "average_review_rating": 0,
                      "balances": [
                        {
                          "balance": "1500.0",
                          "breakdown": {
                            "available": "1500.0",
                            "finishing_settlement": "0",
                            "in_transit": "0",
                            "pending": "0",
                            "pending_settlements": [
                              {
                                "amount": "0.0",
                                "date": "2026-01-01"
                              }
                            ],
                            "perps": "0",
                            "reserve": "0"
                          },
                          "icon_url": "https://assets.whop.com/tokens/usdt.png",
                          "name": "Tether USD",
                          "price_usd": 1,
                          "symbol": "USDT",
                          "value_usd": "1500.00"
                        }
                      ],
                      "banner_image_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "business_address": {
                        "city": "Austin",
                        "country": "US",
                        "line1": "4180 Burnet Rd",
                        "line2": "Suite 2",
                        "postal_code": "78756",
                        "state": "TX"
                      },
                      "business_name": "Shine Time Auto Detailing, LLC",
                      "business_type": "services",
                      "can_transfer_pending_balance_to_children": false,
                      "cancellation_policy": {
                        "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                        "content_type": "image/png",
                        "created_at": "2026-01-01T12:00:00.000Z",
                        "duration_seconds": null,
                        "filename": "coating-manual.pdf",
                        "height": 100,
                        "id": "file_xxxxxxxxxxxxxx",
                        "multipart_chunk_size": 5242880,
                        "multipart_upload_id": "upload-id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                          }
                        ],
                        "object": "file",
                        "optimized_url": null,
                        "removed_by_moderation": false,
                        "size": 76,
                        "upload_headers": {
                          "key": "value"
                        },
                        "upload_status": "pending",
                        "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                        "visibility": "public",
                        "waveform_url": null,
                        "width": 100
                      },
                      "capabilities": {
                        "accept_bank_payments": "active",
                        "accept_bnpl_payments": "active",
                        "accept_card_payments": "active",
                        "accept_card_present_payments": "active",
                        "bank_deposit": "active",
                        "card_deposit": "active",
                        "card_issuing": "active",
                        "crypto_deposit": "active",
                        "crypto_payout": "active",
                        "instant_payout": "active",
                        "run_ads": "active",
                        "standard_payout": "active",
                        "transfer": "active"
                      },
                      "card_present_readiness": [
                        {
                          "platform": "ios",
                          "status": "unsupported",
                          "supported_countries": [
                            "AT"
                          ]
                        }
                      ],
                      "cards": {
                        "decline_reason": null,
                        "kind": null,
                        "status": "approved"
                      },
                      "collect_vat_id": false,
                      "company_formation": {
                        "documents": [
                          {
                            "id": "file_xxxxxxxxxxxxxx",
                            "name": "Articles of Organization",
                            "type": "articles_of_organization",
                            "url": "https://whop-assets-example.s3.amazonaws.com/uploads/audio/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                          }
                        ],
                        "ein_registered": false,
                        "legal_name": "Shine Time Auto Detailing, LLC",
                        "signatures": {
                          "form8821": {
                            "expires_at": "2026-01-01T12:00:00.000Z",
                            "status": "pending",
                            "url": "https://sign.doola.com/shine-time-auto-detailing/form8821"
                          },
                          "ss4": {
                            "expires_at": "2026-01-01T12:00:00.000Z",
                            "status": "pending",
                            "url": "https://sign.doola.com/shine-time-auto-detailing/form8821"
                          }
                        },
                        "state_registered": true
                      },
                      "country": "us",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "customers_l30d": 1,
                      "deleted_at": "2026-01-01T12:00:00.000Z",
                      "description": "Mobile ceramic coating, paint correction, and interior detailing across the Austin metro.",
                      "dispute_fighter_enabled": false,
                      "dispute_rate": 0,
                      "economic_intelligence": false,
                      "email": "marcus@shinetime.example",
                      "eula": {
                        "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                        "content_type": "image/png",
                        "created_at": "2026-01-01T12:00:00.000Z",
                        "duration_seconds": null,
                        "filename": "coating-manual.pdf",
                        "height": 100,
                        "id": "file_xxxxxxxxxxxxxx",
                        "multipart_chunk_size": 5242880,
                        "multipart_upload_id": "upload-id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                          }
                        ],
                        "object": "file",
                        "optimized_url": null,
                        "removed_by_moderation": false,
                        "size": 76,
                        "upload_headers": {
                          "key": "value"
                        },
                        "upload_status": "pending",
                        "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                        "visibility": "public",
                        "waveform_url": null,
                        "width": 100
                      },
                      "external_id": "connected_account_123",
                      "financing": {
                        "application_id": "inrq_xxxxxxxxxxxxxx",
                        "status": "requires_collection"
                      },
                      "funds_release_at": "funds_release_at",
                      "home_preferences": [
                        "hide_member_count"
                      ],
                      "id": "biz_xxxxxxxxxxxxxx",
                      "industry_type": "car_detailing",
                      "invoice_prefix": "INV",
                      "level": {
                        "account_level": 0,
                        "current": 0,
                        "points": 0,
                        "points_by_source": {
                          "actions": 0,
                          "ads": 0,
                          "cards": 0,
                          "partners": 0,
                          "trading": 0
                        },
                        "resets_at": "2026-01-01T12:00:00.000Z"
                      },
                      "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "merchant_of_record": "whop",
                      "metadata": {
                        "external_id": "connected_account_123"
                      },
                      "negative_balance_liability": "whop",
                      "onboarding_type": "platform",
                      "opengraph_image_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "opengraph_image_variant": "white",
                      "orchestration_enabled": true,
                      "other_business_description": "other_business_description",
                      "other_industry_description": "other_industry_description",
                      "owner": {
                        "badges": [
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "user_xxxxxxxxxxxxxx",
                        "name": "Dana Whitfield",
                        "profile_picture": {
                          "url": "https://ui-avatars.com/api/"
                        },
                        "username": "danawhitfield"
                      },
                      "parent_account": {
                        "fees": {
                          "crypto_swap_markup": {
                            "fixed_fee_usd": 0,
                            "percentage_fee": 3
                          },
                          "transfer_markup": {
                            "fixed_fee_usd": 0,
                            "percentage_fee": 0
                          }
                        },
                        "id": "biz_xxxxxxxxxxxxxx",
                        "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                        "route": "shine-time-holdings",
                        "title": "Shine Time Holdings"
                      },
                      "partner": {
                        "badges": [
                          {
                            "type": "whop_team"
                          }
                        ],
                        "email": null,
                        "id": "id",
                        "name": null,
                        "profile_picture": {
                          "url": "https://ui-avatars.com/api/"
                        },
                        "referring_account": {
                          "id": "biz_xxxxxxxxxxxxxx",
                          "title": "Shine Time Auto Detailing"
                        },
                        "username": "username",
                        "whop_partner_verified_at": null
                      },
                      "payment_controls": {
                        "checkout_limit": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "dispute_alert_auto_refund": {
                          "locked": false,
                          "threshold_usd": 500
                        },
                        "dispute_alert_fee_usd": 29,
                        "dispute_insurance": null,
                        "enforce_3ds": false,
                        "financing_disabled": false,
                        "high_risk_processing_fee_percentage": 0,
                        "payment_method_warnings": [
                          {
                            "key": "value"
                          }
                        ],
                        "pending_auto_topup_fee_percentage": 2,
                        "pending_balance_delay_days": 0,
                        "reserve": {
                          "amount": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "hold_period_days": 14,
                          "percentage": 15,
                          "set_by": "whop"
                        },
                        "resolution_center_auto_refund": {
                          "card_threshold_usd": 49.99,
                          "financing_threshold_usd": 25,
                          "locked": false,
                          "message": "We refunded your payment. Sorry it didn't work out.",
                          "paypal_threshold_usd": 40
                        },
                        "restricted_payment_methods": [
                          "card_visa"
                        ],
                        "undated_pending_reason": null,
                        "withdrawal_schedule": {
                          "day": null,
                          "frequency": "manual",
                          "next_payout_date": null
                        }
                      },
                      "payment_method_configuration": {
                        "disabled": [
                          "card"
                        ],
                        "enabled": [
                          "card"
                        ],
                        "include_platform_defaults": true
                      },
                      "platform_credits": [
                        {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        }
                      ],
                      "privacy_policy": {
                        "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                        "content_type": "image/png",
                        "created_at": "2026-01-01T12:00:00.000Z",
                        "duration_seconds": null,
                        "filename": "coating-manual.pdf",
                        "height": 100,
                        "id": "file_xxxxxxxxxxxxxx",
                        "multipart_chunk_size": 5242880,
                        "multipart_upload_id": "upload-id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                          }
                        ],
                        "object": "file",
                        "optimized_url": null,
                        "removed_by_moderation": false,
                        "size": 76,
                        "upload_headers": {
                          "key": "value"
                        },
                        "upload_status": "pending",
                        "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                        "visibility": "public",
                        "waveform_url": null,
                        "width": 100
                      },
                      "product_tax_code": {
                        "id": "ptc_xxxxxxxxxxxxxx",
                        "name": "Services",
                        "product_type": "services"
                      },
                      "published_reviews_count": 0,
                      "recommended_actions": [
                        {
                          "action": "theme_business",
                          "blocked_capabilities": [
                            "blocked_capabilities"
                          ],
                          "cta": "cta",
                          "cta_label": "cta_label",
                          "description": "description",
                          "icon_url": null,
                          "impact_score": null,
                          "reasoning": null,
                          "status": "optional",
                          "title": "title"
                        }
                      ],
                      "reports": {
                        "direct_count": 0,
                        "total_count": 0
                      },
                      "require_2fa": false,
                      "required_actions": [
                        {
                          "action": "deposit_funds",
                          "blocked_capabilities": [
                            "standard_payout"
                          ],
                          "cta": "https://whop.com/dashboard/biz_xxxxxxxxxxxxxx/balance/",
                          "cta_label": "Verify now",
                          "description": "Complete verification to withdraw your earnings.",
                          "icon_url": "https://whop.com/illustrations/orange/shield.svg",
                          "status": "required",
                          "title": "Complete your identity verification"
                        }
                      ],
                      "return_policy": {
                        "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                        "content_type": "image/png",
                        "created_at": "2026-01-01T12:00:00.000Z",
                        "duration_seconds": null,
                        "filename": "coating-manual.pdf",
                        "height": 100,
                        "id": "file_xxxxxxxxxxxxxx",
                        "multipart_chunk_size": 5242880,
                        "multipart_upload_id": "upload-id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                          }
                        ],
                        "object": "file",
                        "optimized_url": null,
                        "removed_by_moderation": false,
                        "size": 76,
                        "upload_headers": {
                          "key": "value"
                        },
                        "upload_status": "pending",
                        "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                        "visibility": "public",
                        "waveform_url": null,
                        "width": 100
                      },
                      "rewards": [
                        {
                          "id": "id",
                          "qualification_amount": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "qualification_progress": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "qualification_type": "sales",
                          "reward_amount": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "status": "in_progress"
                        }
                      ],
                      "route": "jordan",
                      "send_customer_emails": false,
                      "shipping_policy": {
                        "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                        "content_type": "image/png",
                        "created_at": "2026-01-01T12:00:00.000Z",
                        "duration_seconds": null,
                        "filename": "coating-manual.pdf",
                        "height": 100,
                        "id": "file_xxxxxxxxxxxxxx",
                        "multipart_chunk_size": 5242880,
                        "multipart_upload_id": "upload-id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                          }
                        ],
                        "object": "file",
                        "optimized_url": null,
                        "removed_by_moderation": false,
                        "size": 76,
                        "upload_headers": {
                          "key": "value"
                        },
                        "upload_status": "pending",
                        "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                        "visibility": "public",
                        "waveform_url": null,
                        "width": 100
                      },
                      "show_joined_whops": true,
                      "show_reviews_dtc": true,
                      "show_user_directory": true,
                      "social_links": [
                        {
                          "id": "social_1",
                          "title": "@shinetimedetail",
                          "url": "https://instagram.com/shinetimedetail",
                          "website": "x"
                        }
                      ],
                      "statement_descriptor": "BUSINESS",
                      "status": "active",
                      "status_reason": "Suspended - Fraudulent activity",
                      "store_page_config": {
                        "accent_color": null,
                        "layout": null,
                        "profile_variant": null,
                        "whop_affiliate_link": true
                      },
                      "target_audience": "Owners of new and enthusiast vehicles in Austin, TX",
                      "tax_collection_enabled_states": [
                        "AL"
                      ],
                      "tax_identifiers": [
                        {
                          "id": "txid_xxxxxxxxxxxxxx",
                          "tax_id_type": "ad_nrt",
                          "tax_id_value": "DE123456789",
                          "validation": {
                            "reason": null,
                            "status": "unverified"
                          }
                        }
                      ],
                      "tax_remitted_by": "whop",
                      "tax_type": "inclusive",
                      "terms_of_service": {
                        "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                        "content_type": "image/png",
                        "created_at": "2026-01-01T12:00:00.000Z",
                        "duration_seconds": null,
                        "filename": "coating-manual.pdf",
                        "height": 100,
                        "id": "file_xxxxxxxxxxxxxx",
                        "multipart_chunk_size": 5242880,
                        "multipart_upload_id": "upload-id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                          }
                        ],
                        "object": "file",
                        "optimized_url": null,
                        "removed_by_moderation": false,
                        "size": 76,
                        "upload_headers": {
                          "key": "value"
                        },
                        "upload_status": "pending",
                        "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                        "visibility": "public",
                        "waveform_url": null,
                        "width": 100
                      },
                      "three_ds_level": "mandate_challenge",
                      "title": "Shine Time Auto Detailing",
                      "total_earned_usd": 0,
                      "total_usd": "50.00",
                      "trading": {
                        "account_id": null,
                        "hyperliquid": {
                          "address": "address",
                          "depositable": null,
                          "margin_summary": {
                            "account_value": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "total_margin_used": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "total_position_notional": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "withdrawable": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            }
                          },
                          "positions": [
                            {
                              "entry_price": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "hyperliquid": {
                                "cumulative_funding": {
                                  "all_time": {
                                    "amount": "-1234.56",
                                    "currency": "usd",
                                    "decimals": 2,
                                    "display_decimals": 2
                                  },
                                  "since_change": {
                                    "amount": "-1234.56",
                                    "currency": "usd",
                                    "decimals": 2,
                                    "display_decimals": 2
                                  },
                                  "since_open": {
                                    "amount": "-1234.56",
                                    "currency": "usd",
                                    "decimals": 2,
                                    "display_decimals": 2
                                  }
                                },
                                "leverage": {
                                  "type": "cross",
                                  "value": 1
                                },
                                "liquidation_price": {
                                  "amount": "-1234.56",
                                  "currency": "usd",
                                  "decimals": 2,
                                  "display_decimals": 2
                                },
                                "margin_used": {
                                  "amount": "-1234.56",
                                  "currency": "usd",
                                  "decimals": 2,
                                  "display_decimals": 2
                                },
                                "return_on_equity": "return_on_equity"
                              },
                              "id": "id",
                              "market": "market",
                              "object": "trading_position",
                              "position_value": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "side": "long",
                              "size": "size",
                              "unrealized_pnl": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              }
                            }
                          ],
                          "websocket_subscriptions": [
                            {
                              "channel": "clearinghouse_state",
                              "message": "message"
                            }
                          ],
                          "websocket_url": "websocket_url"
                        },
                        "id": "id",
                        "object": "trading_account",
                        "provider": "hyperliquid",
                        "spot": {
                          "holdings": [
                            {
                              "average_entry_price": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "cost_basis": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "market": "market",
                              "realized_pnl": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "unrealized_pnl": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "unrealized_pnl_percentage": null
                            }
                          ]
                        },
                        "user_id": null
                      },
                      "use_logo_as_opengraph_image_fallback": false,
                      "verification": {
                        "business": null,
                        "individual": null
                      },
                      "volume_l30d_usd": 0,
                      "volume_usd": 1.1,
                      "wallet": {
                        "address": "0xabc123",
                        "id": "cwal_xxxxxxxxxxxxxx",
                        "network": "solana"
                      },
                      "website": "https://shinetimedetail.com",
                      "whop_partner_enabled_at": "whop_partner_enabled_at"
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": false,
                    "has_previous_page": false,
                    "start_cursor": "WyJjdXJzb3IiLDFd"
                  }
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ListAccountsResponse(
            data: [
                Account(
                    adsSpendUsd: Nullable<Double>.value(0),
                    averageReviewRating: 0,
                    balances: [
                        AccountBalanceToken(
                            balance: "1500.0",
                            breakdown: AccountBalanceBreakdown(
                                available: "1500.0",
                                finishingSettlement: "0",
                                inTransit: "0",
                                pending: "0",
                                pendingSettlements: [
                                    AccountBalanceSettlement(
                                        amount: "0.0",
                                        date: "2026-01-01"
                                    )
                                ],
                                perps: "0",
                                reserve: "0"
                            ),
                            iconUrl: Nullable<String>.value("https://assets.whop.com/tokens/usdt.png"),
                            name: "Tether USD",
                            priceUsd: Nullable<Double>.value(1),
                            symbol: "USDT",
                            valueUsd: Nullable<String>.value("1500.00")
                        )
                    ],
                    bannerImageUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                    businessAddress: Nullable<[String: JSONValue]>.value([
                        "city": JSONValue.string("Austin"), 
                        "country": JSONValue.string("US"), 
                        "line1": JSONValue.string("4180 Burnet Rd"), 
                        "line2": JSONValue.string("Suite 2"), 
                        "postal_code": JSONValue.string("78756"), 
                        "state": JSONValue.string("TX")
                    ]),
                    businessName: Nullable<String>.value("Shine Time Auto Detailing, LLC"),
                    businessType: Nullable<String>.value("services"),
                    canTransferPendingBalanceToChildren: false,
                    cancellationPolicy: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                        contentType: Nullable<String>.value("image/png"),
                        createdAt: "2026-01-01T12:00:00.000Z",
                        durationSeconds: .null,
                        filename: Nullable<String>.value("coating-manual.pdf"),
                        height: Nullable<Int>.value(100),
                        id: "file_xxxxxxxxxxxxxx",
                        multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                        multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                            )
                        ])),
                        object: "file",
                        optimizedUrl: .null,
                        removedByModeration: false,
                        size: Nullable<Int>.value(76),
                        uploadHeaders: Optional([
                            "key": JSONValue.string("value")
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                        url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                        visibility: FileVisibility.public,
                        waveformUrl: .null,
                        width: Nullable<Int>.value(100)
                    )),
                    capabilities: Nullable<AccountCapabilities>.value(AccountCapabilities(
                        acceptBankPayments: AccountCapabilitiesAcceptBankPayments.active,
                        acceptBnplPayments: AccountCapabilitiesAcceptBnplPayments.active,
                        acceptCardPayments: AccountCapabilitiesAcceptCardPayments.active,
                        acceptCardPresentPayments: AccountCapabilitiesAcceptCardPresentPayments.active,
                        bankDeposit: AccountCapabilitiesBankDeposit.active,
                        cardDeposit: AccountCapabilitiesCardDeposit.active,
                        cardIssuing: AccountCapabilitiesCardIssuing.active,
                        cryptoDeposit: AccountCapabilitiesCryptoDeposit.active,
                        cryptoPayout: AccountCapabilitiesCryptoPayout.active,
                        instantPayout: AccountCapabilitiesInstantPayout.active,
                        runAds: AccountCapabilitiesRunAds.active,
                        standardPayout: AccountCapabilitiesStandardPayout.active,
                        transfer: AccountCapabilitiesTransfer.active
                    )),
                    cardPresentReadiness: Nullable<[AccountCardPresentReadiness]>.value([
                        AccountCardPresentReadiness(
                            platform: AccountCardPresentReadinessPlatform.ios,
                            status: AccountCardPresentReadinessStatus.unsupported,
                            supportedCountries: [
                                "AT"
                            ]
                        )
                    ]),
                    cards: Nullable<AccountCards>.value(AccountCards(
                        declineReason: .null,
                        kind: .null,
                        status: AccountCardsStatus.approved
                    )),
                    collectVatId: false,
                    companyFormation: AccountCompanyFormation(
                        documents: Optional([
                            AccountCompanyFormationDocument(
                                id: "file_xxxxxxxxxxxxxx",
                                name: "Articles of Organization",
                                type: "articles_of_organization",
                                url: "https://whop-assets-example.s3.amazonaws.com/uploads/audio/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                            )
                        ]),
                        einRegistered: Optional(false),
                        legalName: Optional(Nullable<String>.value("Shine Time Auto Detailing, LLC")),
                        signatures: Optional(AccountCompanyFormationSignatures(
                            form8821: Optional(AccountCompanyFormationSignatureRequest(
                                expiresAt: Optional("2026-01-01T12:00:00.000Z"),
                                status: AccountCompanyFormationSignatureRequestStatus.pending,
                                url: Optional("https://sign.doola.com/shine-time-auto-detailing/form8821")
                            )),
                            ss4: Optional(AccountCompanyFormationSignatureRequest(
                                expiresAt: Optional("2026-01-01T12:00:00.000Z"),
                                status: AccountCompanyFormationSignatureRequestStatus.pending,
                                url: Optional("https://sign.doola.com/shine-time-auto-detailing/form8821")
                            ))
                        )),
                        stateRegistered: Optional(true)
                    ),
                    country: Nullable<String>.value("us"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    customersL30D: Nullable<Int>.value(1),
                    deletedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    description: Nullable<String>.value("Mobile ceramic coating, paint correction, and interior detailing across the Austin metro."),
                    disputeFighterEnabled: false,
                    disputeRate: Nullable<Double>.value(0),
                    economicIntelligence: false,
                    email: Nullable<String>.value("marcus@shinetime.example"),
                    eula: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                        contentType: Nullable<String>.value("image/png"),
                        createdAt: "2026-01-01T12:00:00.000Z",
                        durationSeconds: .null,
                        filename: Nullable<String>.value("coating-manual.pdf"),
                        height: Nullable<Int>.value(100),
                        id: "file_xxxxxxxxxxxxxx",
                        multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                        multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                            )
                        ])),
                        object: "file",
                        optimizedUrl: .null,
                        removedByModeration: false,
                        size: Nullable<Int>.value(76),
                        uploadHeaders: Optional([
                            "key": JSONValue.string("value")
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                        url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                        visibility: FileVisibility.public,
                        waveformUrl: .null,
                        width: Nullable<Int>.value(100)
                    )),
                    externalId: Nullable<String>.value("connected_account_123"),
                    financing: Nullable<AccountFinancing>.value(AccountFinancing(
                        applicationId: "inrq_xxxxxxxxxxxxxx",
                        status: AccountFinancingStatus.requiresCollection
                    )),
                    fundsReleaseAt: Nullable<String>.value("funds_release_at"),
                    homePreferences: [
                        AccountHomePreferencesItem.hideMemberCount
                    ],
                    id: "biz_xxxxxxxxxxxxxx",
                    industryType: Nullable<String>.value("car_detailing"),
                    invoicePrefix: Nullable<String>.value("INV"),
                    level: Nullable<AccountLevel>.value(AccountLevel(
                        accountLevel: 0,
                        current: 0,
                        points: 0,
                        pointsBySource: OwnerLevelPoints(
                            actions: 0,
                            ads: 0,
                            cards: 0,
                            partners: 0,
                            trading: 0
                        ),
                        resetsAt: "2026-01-01T12:00:00.000Z"
                    )),
                    logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                    merchantOfRecord: Nullable<AccountMerchantOfRecord>.value(AccountMerchantOfRecord.whop),
                    metadata: [
                        "external_id": JSONValue.string("connected_account_123")
                    ],
                    negativeBalanceLiability: Nullable<AccountNegativeBalanceLiability>.value(AccountNegativeBalanceLiability.whop),
                    onboardingType: Nullable<AccountOnboardingType>.value(AccountOnboardingType.platform),
                    opengraphImageUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                    opengraphImageVariant: Nullable<AccountOpengraphImageVariant>.value(AccountOpengraphImageVariant.white),
                    orchestrationEnabled: true,
                    otherBusinessDescription: Nullable<String>.value("other_business_description"),
                    otherIndustryDescription: Nullable<String>.value("other_industry_description"),
                    owner: UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "user_xxxxxxxxxxxxxx",
                        name: Nullable<String>.value("Dana Whitfield"),
                        profilePicture: UserProfilePicture(
                            url: "https://ui-avatars.com/api/"
                        ),
                        username: "danawhitfield"
                    ),
                    parentAccount: Nullable<AccountParent>.value(AccountParent(
                        fees: Optional([
                            "crypto_swap_markup": AccountParentFeesValue(
                                fixedFeeUsd: 0,
                                percentageFee: 3
                            ), 
                            "transfer_markup": AccountParentFeesValue(
                                fixedFeeUsd: 0,
                                percentageFee: 0
                            )
                        ]),
                        id: "biz_xxxxxxxxxxxxxx",
                        logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                        route: "shine-time-holdings",
                        title: "Shine Time Holdings"
                    )),
                    partner: Optional(Nullable<AccountPartner>.value(AccountPartner(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        email: .null,
                        id: "id",
                        name: .null,
                        profilePicture: UserProfilePicture(
                            url: "https://ui-avatars.com/api/"
                        ),
                        referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                            id: "biz_xxxxxxxxxxxxxx",
                            title: "Shine Time Auto Detailing"
                        )),
                        username: "username",
                        whopPartnerVerifiedAt: .null
                    ))),
                    paymentControls: Nullable<AccountPaymentControls>.value(AccountPaymentControls(
                        checkoutLimit: Nullable<Money>.value(Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        )),
                        disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl(
                            locked: false,
                            thresholdUsd: Nullable<Double>.value(500)
                        ),
                        disputeAlertFeeUsd: Nullable<Double>.value(29),
                        disputeInsurance: .null,
                        enforce3Ds: false,
                        financingDisabled: false,
                        highRiskProcessingFeePercentage: 0,
                        paymentMethodWarnings: [
                            [
                                "key": JSONValue.string("value")
                            ]
                        ],
                        pendingAutoTopupFeePercentage: 2,
                        pendingBalanceDelayDays: 0,
                        reserve: AccountReserveControl(
                            amount: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            holdPeriodDays: 14,
                            percentage: Nullable<Double>.value(15),
                            setBy: AccountReserveControlSetBy.whop
                        ),
                        resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl(
                            cardThresholdUsd: Nullable<Double>.value(49.99),
                            financingThresholdUsd: Nullable<Double>.value(25),
                            locked: false,
                            message: Nullable<String>.value("We refunded your payment. Sorry it didn't work out."),
                            paypalThresholdUsd: Nullable<Double>.value(40)
                        ),
                        restrictedPaymentMethods: [
                            AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa
                        ],
                        undatedPendingReason: .null,
                        withdrawalSchedule: AccountWithdrawalScheduleControl(
                            day: .null,
                            frequency: AccountWithdrawalScheduleControlFrequency.manual,
                            nextPayoutDate: .null
                        )
                    )),
                    paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                        disabled: [
                            "card"
                        ],
                        enabled: [
                            "card"
                        ],
                        includePlatformDefaults: true
                    )),
                    platformCredits: [
                        Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        )
                    ],
                    privacyPolicy: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                        contentType: Nullable<String>.value("image/png"),
                        createdAt: "2026-01-01T12:00:00.000Z",
                        durationSeconds: .null,
                        filename: Nullable<String>.value("coating-manual.pdf"),
                        height: Nullable<Int>.value(100),
                        id: "file_xxxxxxxxxxxxxx",
                        multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                        multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                            )
                        ])),
                        object: "file",
                        optimizedUrl: .null,
                        removedByModeration: false,
                        size: Nullable<Int>.value(76),
                        uploadHeaders: Optional([
                            "key": JSONValue.string("value")
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                        url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                        visibility: FileVisibility.public,
                        waveformUrl: .null,
                        width: Nullable<Int>.value(100)
                    )),
                    productTaxCode: Nullable<[String: JSONValue]>.value([
                        "id": JSONValue.string("ptc_xxxxxxxxxxxxxx"), 
                        "name": JSONValue.string("Services"), 
                        "product_type": JSONValue.string("services")
                    ]),
                    publishedReviewsCount: 0,
                    recommendedActions: Nullable<[AccountRecommendedAction]>.value([
                        AccountRecommendedAction(
                            action: AccountRecommendedActionAction.themeBusiness,
                            blockedCapabilities: [
                                "blocked_capabilities"
                            ],
                            cta: "cta",
                            ctaLabel: "cta_label",
                            description: "description",
                            iconUrl: .null,
                            impactScore: .null,
                            reasoning: .null,
                            status: AccountRecommendedActionStatus.optional,
                            title: "title"
                        )
                    ]),
                    reports: Optional(TeamReports(
                        directCount: 0,
                        totalCount: 0
                    )),
                    require2Fa: false,
                    requiredActions: Nullable<[AccountRequiredAction]>.value([
                        AccountRequiredAction(
                            action: AccountRequiredActionAction.depositFunds,
                            blockedCapabilities: [
                                "standard_payout"
                            ],
                            cta: Nullable<String>.value("https://whop.com/dashboard/biz_xxxxxxxxxxxxxx/balance/"),
                            ctaLabel: "Verify now",
                            description: "Complete verification to withdraw your earnings.",
                            iconUrl: Nullable<String>.value("https://whop.com/illustrations/orange/shield.svg"),
                            status: AccountRequiredActionStatus.required,
                            title: "Complete your identity verification"
                        )
                    ]),
                    returnPolicy: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                        contentType: Nullable<String>.value("image/png"),
                        createdAt: "2026-01-01T12:00:00.000Z",
                        durationSeconds: .null,
                        filename: Nullable<String>.value("coating-manual.pdf"),
                        height: Nullable<Int>.value(100),
                        id: "file_xxxxxxxxxxxxxx",
                        multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                        multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                            )
                        ])),
                        object: "file",
                        optimizedUrl: .null,
                        removedByModeration: false,
                        size: Nullable<Int>.value(76),
                        uploadHeaders: Optional([
                            "key": JSONValue.string("value")
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                        url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                        visibility: FileVisibility.public,
                        waveformUrl: .null,
                        width: Nullable<Int>.value(100)
                    )),
                    rewards: Optional([
                        AccountPartnerReward(
                            id: "id",
                            qualificationAmount: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            qualificationProgress: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            qualificationType: AccountPartnerRewardQualificationType.sales,
                            rewardAmount: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            status: AccountPartnerRewardStatus.inProgress
                        )
                    ]),
                    route: "jordan",
                    sendCustomerEmails: false,
                    shippingPolicy: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                        contentType: Nullable<String>.value("image/png"),
                        createdAt: "2026-01-01T12:00:00.000Z",
                        durationSeconds: .null,
                        filename: Nullable<String>.value("coating-manual.pdf"),
                        height: Nullable<Int>.value(100),
                        id: "file_xxxxxxxxxxxxxx",
                        multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                        multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                            )
                        ])),
                        object: "file",
                        optimizedUrl: .null,
                        removedByModeration: false,
                        size: Nullable<Int>.value(76),
                        uploadHeaders: Optional([
                            "key": JSONValue.string("value")
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                        url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                        visibility: FileVisibility.public,
                        waveformUrl: .null,
                        width: Nullable<Int>.value(100)
                    )),
                    showJoinedWhops: true,
                    showReviewsDtc: true,
                    showUserDirectory: true,
                    socialLinks: [
                        AccountSocialLink(
                            id: "social_1",
                            title: Nullable<String>.value("@shinetimedetail"),
                            url: "https://instagram.com/shinetimedetail",
                            website: AccountSocialLinkWebsite.x
                        )
                    ],
                    statementDescriptor: Nullable<String>.value("BUSINESS"),
                    status: Nullable<String>.value("active"),
                    statusReason: Nullable<String>.value("Suspended - Fraudulent activity"),
                    storePageConfig: AccountStorePageConfig(
                        accentColor: .null,
                        layout: .null,
                        profileVariant: .null,
                        whopAffiliateLink: true
                    ),
                    targetAudience: Nullable<String>.value("Owners of new and enthusiast vehicles in Austin, TX"),
                    taxCollectionEnabledStates: [
                        "AL"
                    ],
                    taxIdentifiers: [
                        AccountTaxIdentifier(
                            id: "txid_xxxxxxxxxxxxxx",
                            taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                            taxIdValue: "DE123456789",
                            validation: AccountTaxValidation(
                                reason: .null,
                                status: AccountTaxValidationStatus.unverified
                            )
                        )
                    ],
                    taxRemittedBy: Nullable<AccountTaxRemittedBy>.value(AccountTaxRemittedBy.whop),
                    taxType: Nullable<AccountTaxType>.value(AccountTaxType.inclusive),
                    termsOfService: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                        contentType: Nullable<String>.value("image/png"),
                        createdAt: "2026-01-01T12:00:00.000Z",
                        durationSeconds: .null,
                        filename: Nullable<String>.value("coating-manual.pdf"),
                        height: Nullable<Int>.value(100),
                        id: "file_xxxxxxxxxxxxxx",
                        multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                        multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                            )
                        ])),
                        object: "file",
                        optimizedUrl: .null,
                        removedByModeration: false,
                        size: Nullable<Int>.value(76),
                        uploadHeaders: Optional([
                            "key": JSONValue.string("value")
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                        url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                        visibility: FileVisibility.public,
                        waveformUrl: .null,
                        width: Nullable<Int>.value(100)
                    )),
                    threeDsLevel: Nullable<AccountThreeDsLevel>.value(AccountThreeDsLevel.mandateChallenge),
                    title: "Shine Time Auto Detailing",
                    totalEarnedUsd: Nullable<Double>.value(0),
                    totalUsd: Nullable<String>.value("50.00"),
                    trading: Nullable<TradingAccount>.value(TradingAccount(
                        accountId: .null,
                        hyperliquid: Nullable<TradingHyperliquidAccount>.value(TradingHyperliquidAccount(
                            address: "address",
                            depositable: .null,
                            marginSummary: Nullable<TradingMarginSummary>.value(TradingMarginSummary(
                                accountValue: Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                ),
                                totalMarginUsed: Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                ),
                                totalPositionNotional: Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                ),
                                withdrawable: Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                )
                            )),
                            positions: Nullable<[TradingPosition]>.value([
                                TradingPosition(
                                    entryPrice: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    hyperliquid: Nullable<TradingHyperliquidPosition>.value(TradingHyperliquidPosition(
                                        cumulativeFunding: TradingCumulativeFunding(
                                            allTime: Nullable<Money>.value(Money(
                                                amount: "-1234.56",
                                                currency: "usd",
                                                decimals: 2,
                                                displayDecimals: 2
                                            )),
                                            sinceChange: Nullable<Money>.value(Money(
                                                amount: "-1234.56",
                                                currency: "usd",
                                                decimals: 2,
                                                displayDecimals: 2
                                            )),
                                            sinceOpen: Nullable<Money>.value(Money(
                                                amount: "-1234.56",
                                                currency: "usd",
                                                decimals: 2,
                                                displayDecimals: 2
                                            ))
                                        ),
                                        leverage: TradingPositionLeverage(
                                            type: TradingPositionLeverageType.cross,
                                            value: 1
                                        ),
                                        liquidationPrice: Nullable<Money>.value(Money(
                                            amount: "-1234.56",
                                            currency: "usd",
                                            decimals: 2,
                                            displayDecimals: 2
                                        )),
                                        marginUsed: Money(
                                            amount: "-1234.56",
                                            currency: "usd",
                                            decimals: 2,
                                            displayDecimals: 2
                                        ),
                                        returnOnEquity: "return_on_equity"
                                    )),
                                    id: "id",
                                    market: "market",
                                    object: TradingPositionObject.tradingPosition,
                                    positionValue: Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    ),
                                    side: TradingPositionSide.long,
                                    size: "size",
                                    unrealizedPnl: Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )
                                )
                            ]),
                            websocketSubscriptions: [
                                TradingWebsocketSubscription(
                                    channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                                    message: "message"
                                )
                            ],
                            websocketUrl: "websocket_url"
                        )),
                        id: "id",
                        object: TradingAccountObject.tradingAccount,
                        provider: TradingAccountProvider.hyperliquid,
                        spot: Nullable<TradingSpotAccount>.value(TradingSpotAccount(
                            holdings: [
                                TradingSpotHolding(
                                    averageEntryPrice: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    costBasis: Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    ),
                                    market: "market",
                                    realizedPnl: Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    ),
                                    unrealizedPnl: Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    ),
                                    unrealizedPnlPercentage: .null
                                )
                            ]
                        )),
                        userId: .null
                    )),
                    useLogoAsOpengraphImageFallback: false,
                    verification: [
                        "business": JSONValue.value, 
                        "individual": JSONValue.value
                    ],
                    volumeL30DUsd: Nullable<Double>.value(0),
                    volumeUsd: Nullable<Double>.value(1.1),
                    wallet: Nullable<AccountWallet>.value(AccountWallet(
                        address: "0xabc123",
                        id: "cwal_xxxxxxxxxxxxxx",
                        network: AccountWalletNetwork.solana
                    )),
                    website: Nullable<String>.value("https://shinetimedetail.com"),
                    whopPartnerEnabledAt: Optional(Nullable<String>.value("whop_partner_enabled_at"))
                )
            ],
            pageInfo: ListAccountsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.accounts.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func list2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "ads_spend_usd": 1.1,
                      "average_review_rating": 1.1,
                      "balances": [
                        {
                          "balance": "balance",
                          "breakdown": {
                            "available": "available",
                            "finishing_settlement": "finishing_settlement",
                            "in_transit": "in_transit",
                            "pending": "pending",
                            "pending_settlements": [
                              {
                                "amount": "amount",
                                "date": "date"
                              },
                              {
                                "amount": "amount",
                                "date": "date"
                              }
                            ],
                            "perps": "perps",
                            "reserve": "reserve"
                          },
                          "icon_url": "icon_url",
                          "name": "name",
                          "price_usd": 1.1,
                          "symbol": "symbol",
                          "value_usd": "value_usd"
                        },
                        {
                          "balance": "balance",
                          "breakdown": {
                            "available": "available",
                            "finishing_settlement": "finishing_settlement",
                            "in_transit": "in_transit",
                            "pending": "pending",
                            "pending_settlements": [
                              {
                                "amount": "amount",
                                "date": "date"
                              },
                              {
                                "amount": "amount",
                                "date": "date"
                              }
                            ],
                            "perps": "perps",
                            "reserve": "reserve"
                          },
                          "icon_url": "icon_url",
                          "name": "name",
                          "price_usd": 1.1,
                          "symbol": "symbol",
                          "value_usd": "value_usd"
                        }
                      ],
                      "banner_image_url": "banner_image_url",
                      "business_address": {
                        "business_address": {
                          "key": "value"
                        }
                      },
                      "business_name": "business_name",
                      "business_type": "business_type",
                      "can_transfer_pending_balance_to_children": true,
                      "cancellation_policy": {
                        "blurhash": "blurhash",
                        "content_type": "content_type",
                        "created_at": "created_at",
                        "duration_seconds": 1.1,
                        "filename": "filename",
                        "height": 1,
                        "id": "id",
                        "multipart_chunk_size": 1,
                        "multipart_upload_id": "multipart_upload_id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "url"
                          },
                          {
                            "part_number": 1,
                            "url": "url"
                          }
                        ],
                        "object": "object",
                        "optimized_url": "optimized_url",
                        "removed_by_moderation": true,
                        "size": 1,
                        "upload_headers": {
                          "upload_headers": {
                            "key": "value"
                          }
                        },
                        "upload_status": "pending",
                        "upload_url": "upload_url",
                        "url": "url",
                        "visibility": "public",
                        "waveform_url": "waveform_url",
                        "width": 1
                      },
                      "capabilities": {
                        "accept_bank_payments": "active",
                        "accept_bnpl_payments": "active",
                        "accept_card_payments": "active",
                        "accept_card_present_payments": "active",
                        "bank_deposit": "active",
                        "card_deposit": "active",
                        "card_issuing": "active",
                        "crypto_deposit": "active",
                        "crypto_payout": "active",
                        "instant_payout": "active",
                        "run_ads": "active",
                        "standard_payout": "active",
                        "transfer": "active"
                      },
                      "card_present_readiness": [
                        {
                          "platform": "ios",
                          "status": "unsupported",
                          "supported_countries": [
                            "supported_countries",
                            "supported_countries"
                          ]
                        },
                        {
                          "platform": "ios",
                          "status": "unsupported",
                          "supported_countries": [
                            "supported_countries",
                            "supported_countries"
                          ]
                        }
                      ],
                      "cards": {
                        "decline_reason": "compromised_identity",
                        "kind": "individual",
                        "status": "approved"
                      },
                      "collect_vat_id": true,
                      "company_formation": {
                        "documents": [
                          {
                            "id": "id",
                            "name": "name",
                            "type": "type",
                            "url": "url"
                          },
                          {
                            "id": "id",
                            "name": "name",
                            "type": "type",
                            "url": "url"
                          }
                        ],
                        "ein_registered": true,
                        "legal_name": "legal_name",
                        "signatures": {
                          "form8821": {
                            "expires_at": "expires_at",
                            "status": "pending",
                            "url": "url"
                          },
                          "ss4": {
                            "expires_at": "expires_at",
                            "status": "pending",
                            "url": "url"
                          }
                        },
                        "state_registered": true,
                        "status": "draft"
                      },
                      "country": "country",
                      "created_at": "created_at",
                      "customers_l30d": 1,
                      "deleted_at": "deleted_at",
                      "description": "description",
                      "dispute_fighter_enabled": true,
                      "dispute_rate": 1.1,
                      "economic_intelligence": true,
                      "email": "email",
                      "eula": {
                        "blurhash": "blurhash",
                        "content_type": "content_type",
                        "created_at": "created_at",
                        "duration_seconds": 1.1,
                        "filename": "filename",
                        "height": 1,
                        "id": "id",
                        "multipart_chunk_size": 1,
                        "multipart_upload_id": "multipart_upload_id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "url"
                          },
                          {
                            "part_number": 1,
                            "url": "url"
                          }
                        ],
                        "object": "object",
                        "optimized_url": "optimized_url",
                        "removed_by_moderation": true,
                        "size": 1,
                        "upload_headers": {
                          "upload_headers": {
                            "key": "value"
                          }
                        },
                        "upload_status": "pending",
                        "upload_url": "upload_url",
                        "url": "url",
                        "visibility": "public",
                        "waveform_url": "waveform_url",
                        "width": 1
                      },
                      "external_id": "external_id",
                      "financing": {
                        "application_id": "application_id",
                        "status": "requires_collection"
                      },
                      "funds_release_at": "funds_release_at",
                      "home_preferences": [
                        "hide_member_count",
                        "hide_member_count"
                      ],
                      "id": "id",
                      "industry_type": "industry_type",
                      "invoice_prefix": "invoice_prefix",
                      "level": {
                        "account_level": 1,
                        "current": 1,
                        "points": 1,
                        "points_by_source": {
                          "actions": 1,
                          "ads": 1,
                          "cards": 1,
                          "partners": 1,
                          "trading": 1
                        },
                        "resets_at": "resets_at"
                      },
                      "logo_url": "logo_url",
                      "merchant_of_record": "whop",
                      "metadata": {
                        "metadata": {
                          "key": "value"
                        }
                      },
                      "negative_balance_liability": "whop",
                      "onboarding_type": "platform",
                      "opengraph_image_url": "opengraph_image_url",
                      "opengraph_image_variant": "white",
                      "orchestration_enabled": true,
                      "other_business_description": "other_business_description",
                      "other_industry_description": "other_industry_description",
                      "owner": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      },
                      "parent_account": {
                        "fees": {
                          "fees": {
                            "fixed_fee_usd": 1.1,
                            "percentage_fee": 1.1
                          }
                        },
                        "id": "id",
                        "logo_url": "logo_url",
                        "route": "route",
                        "title": "title"
                      },
                      "partner": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "email": "email",
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "referring_account": {
                          "id": "id",
                          "title": "title"
                        },
                        "username": "username",
                        "whop_partner_verified_at": "whop_partner_verified_at"
                      },
                      "payment_controls": {
                        "checkout_limit": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "dispute_alert_auto_refund": {
                          "locked": true,
                          "threshold_usd": 1.1
                        },
                        "dispute_alert_fee_usd": 1.1,
                        "dispute_insurance": {
                          "enrolled": true,
                          "status": "calibrating"
                        },
                        "enforce_3ds": true,
                        "financing_disabled": true,
                        "high_risk_processing_fee_percentage": 1.1,
                        "payment_method_warnings": [
                          {
                            "payment_method_warnings": {
                              "key": "value"
                            }
                          },
                          {
                            "payment_method_warnings": {
                              "key": "value"
                            }
                          }
                        ],
                        "pending_auto_topup_fee_percentage": 1.1,
                        "pending_balance_delay_days": 1,
                        "reserve": {
                          "amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "hold_period_days": 1,
                          "percentage": 1.1,
                          "set_by": "whop"
                        },
                        "resolution_center_auto_refund": {
                          "card_threshold_usd": 1.1,
                          "financing_threshold_usd": 1.1,
                          "locked": true,
                          "message": "message",
                          "paypal_threshold_usd": 1.1
                        },
                        "restricted_payment_methods": [
                          "card_visa",
                          "card_visa"
                        ],
                        "undated_pending_reason": "kyc_incomplete",
                        "withdrawal_schedule": {
                          "day": 1,
                          "frequency": "manual",
                          "next_payout_date": "next_payout_date"
                        }
                      },
                      "payment_method_configuration": {
                        "disabled": [
                          "disabled",
                          "disabled"
                        ],
                        "enabled": [
                          "enabled",
                          "enabled"
                        ],
                        "include_platform_defaults": true
                      },
                      "platform_credits": [
                        {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        }
                      ],
                      "privacy_policy": {
                        "blurhash": "blurhash",
                        "content_type": "content_type",
                        "created_at": "created_at",
                        "duration_seconds": 1.1,
                        "filename": "filename",
                        "height": 1,
                        "id": "id",
                        "multipart_chunk_size": 1,
                        "multipart_upload_id": "multipart_upload_id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "url"
                          },
                          {
                            "part_number": 1,
                            "url": "url"
                          }
                        ],
                        "object": "object",
                        "optimized_url": "optimized_url",
                        "removed_by_moderation": true,
                        "size": 1,
                        "upload_headers": {
                          "upload_headers": {
                            "key": "value"
                          }
                        },
                        "upload_status": "pending",
                        "upload_url": "upload_url",
                        "url": "url",
                        "visibility": "public",
                        "waveform_url": "waveform_url",
                        "width": 1
                      },
                      "product_tax_code": {
                        "product_tax_code": {
                          "key": "value"
                        }
                      },
                      "published_reviews_count": 1,
                      "recommended_actions": [
                        {
                          "action": "theme_business",
                          "blocked_capabilities": [
                            "blocked_capabilities",
                            "blocked_capabilities"
                          ],
                          "cta": "cta",
                          "cta_label": "cta_label",
                          "description": "description",
                          "icon_url": "icon_url",
                          "impact_score": 1,
                          "reasoning": "reasoning",
                          "status": "optional",
                          "title": "title"
                        },
                        {
                          "action": "theme_business",
                          "blocked_capabilities": [
                            "blocked_capabilities",
                            "blocked_capabilities"
                          ],
                          "cta": "cta",
                          "cta_label": "cta_label",
                          "description": "description",
                          "icon_url": "icon_url",
                          "impact_score": 1,
                          "reasoning": "reasoning",
                          "status": "optional",
                          "title": "title"
                        }
                      ],
                      "reports": {
                        "direct_count": 1,
                        "total_count": 1
                      },
                      "require_2fa": true,
                      "required_actions": [
                        {
                          "action": "deposit_funds",
                          "blocked_capabilities": [
                            "blocked_capabilities",
                            "blocked_capabilities"
                          ],
                          "cta": "cta",
                          "cta_label": "cta_label",
                          "description": "description",
                          "icon_url": "icon_url",
                          "status": "required",
                          "title": "title"
                        },
                        {
                          "action": "deposit_funds",
                          "blocked_capabilities": [
                            "blocked_capabilities",
                            "blocked_capabilities"
                          ],
                          "cta": "cta",
                          "cta_label": "cta_label",
                          "description": "description",
                          "icon_url": "icon_url",
                          "status": "required",
                          "title": "title"
                        }
                      ],
                      "return_policy": {
                        "blurhash": "blurhash",
                        "content_type": "content_type",
                        "created_at": "created_at",
                        "duration_seconds": 1.1,
                        "filename": "filename",
                        "height": 1,
                        "id": "id",
                        "multipart_chunk_size": 1,
                        "multipart_upload_id": "multipart_upload_id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "url"
                          },
                          {
                            "part_number": 1,
                            "url": "url"
                          }
                        ],
                        "object": "object",
                        "optimized_url": "optimized_url",
                        "removed_by_moderation": true,
                        "size": 1,
                        "upload_headers": {
                          "upload_headers": {
                            "key": "value"
                          }
                        },
                        "upload_status": "pending",
                        "upload_url": "upload_url",
                        "url": "url",
                        "visibility": "public",
                        "waveform_url": "waveform_url",
                        "width": 1
                      },
                      "rewards": [
                        {
                          "id": "id",
                          "qualification_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "qualification_progress": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "qualification_type": "sales",
                          "reward_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "status": "in_progress"
                        },
                        {
                          "id": "id",
                          "qualification_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "qualification_progress": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "qualification_type": "sales",
                          "reward_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "status": "in_progress"
                        }
                      ],
                      "route": "route",
                      "send_customer_emails": true,
                      "shipping_policy": {
                        "blurhash": "blurhash",
                        "content_type": "content_type",
                        "created_at": "created_at",
                        "duration_seconds": 1.1,
                        "filename": "filename",
                        "height": 1,
                        "id": "id",
                        "multipart_chunk_size": 1,
                        "multipart_upload_id": "multipart_upload_id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "url"
                          },
                          {
                            "part_number": 1,
                            "url": "url"
                          }
                        ],
                        "object": "object",
                        "optimized_url": "optimized_url",
                        "removed_by_moderation": true,
                        "size": 1,
                        "upload_headers": {
                          "upload_headers": {
                            "key": "value"
                          }
                        },
                        "upload_status": "pending",
                        "upload_url": "upload_url",
                        "url": "url",
                        "visibility": "public",
                        "waveform_url": "waveform_url",
                        "width": 1
                      },
                      "show_joined_whops": true,
                      "show_reviews_dtc": true,
                      "show_user_directory": true,
                      "social_links": [
                        {
                          "id": "id",
                          "title": "title",
                          "url": "url",
                          "website": "x"
                        },
                        {
                          "id": "id",
                          "title": "title",
                          "url": "url",
                          "website": "x"
                        }
                      ],
                      "statement_descriptor": "statement_descriptor",
                      "status": "status",
                      "status_reason": "status_reason",
                      "store_page_config": {
                        "accent_color": "ruby",
                        "layout": "featured",
                        "profile_variant": "personal",
                        "whop_affiliate_link": true
                      },
                      "target_audience": "target_audience",
                      "tax_collection_enabled_states": [
                        "tax_collection_enabled_states",
                        "tax_collection_enabled_states"
                      ],
                      "tax_identifiers": [
                        {
                          "id": "id",
                          "tax_id_type": "ad_nrt",
                          "tax_id_value": "tax_id_value",
                          "validation": {
                            "reason": "invalid_format",
                            "status": "unverified"
                          }
                        },
                        {
                          "id": "id",
                          "tax_id_type": "ad_nrt",
                          "tax_id_value": "tax_id_value",
                          "validation": {
                            "reason": "invalid_format",
                            "status": "unverified"
                          }
                        }
                      ],
                      "tax_remitted_by": "whop",
                      "tax_type": "inclusive",
                      "terms_of_service": {
                        "blurhash": "blurhash",
                        "content_type": "content_type",
                        "created_at": "created_at",
                        "duration_seconds": 1.1,
                        "filename": "filename",
                        "height": 1,
                        "id": "id",
                        "multipart_chunk_size": 1,
                        "multipart_upload_id": "multipart_upload_id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "url"
                          },
                          {
                            "part_number": 1,
                            "url": "url"
                          }
                        ],
                        "object": "object",
                        "optimized_url": "optimized_url",
                        "removed_by_moderation": true,
                        "size": 1,
                        "upload_headers": {
                          "upload_headers": {
                            "key": "value"
                          }
                        },
                        "upload_status": "pending",
                        "upload_url": "upload_url",
                        "url": "url",
                        "visibility": "public",
                        "waveform_url": "waveform_url",
                        "width": 1
                      },
                      "three_ds_level": "mandate_challenge",
                      "title": "title",
                      "total_earned_usd": 1.1,
                      "total_usd": "total_usd",
                      "trading": {
                        "account_id": "account_id",
                        "hyperliquid": {
                          "address": "address",
                          "depositable": "depositable",
                          "margin_summary": {
                            "account_value": {
                              "amount": "amount",
                              "currency": "currency",
                              "decimals": 1,
                              "display_decimals": 1
                            },
                            "total_margin_used": {
                              "amount": "amount",
                              "currency": "currency",
                              "decimals": 1,
                              "display_decimals": 1
                            },
                            "total_position_notional": {
                              "amount": "amount",
                              "currency": "currency",
                              "decimals": 1,
                              "display_decimals": 1
                            },
                            "withdrawable": {
                              "amount": "amount",
                              "currency": "currency",
                              "decimals": 1,
                              "display_decimals": 1
                            }
                          },
                          "positions": [],
                          "websocket_subscriptions": [
                            {
                              "channel": "clearinghouse_state",
                              "message": "message"
                            },
                            {
                              "channel": "clearinghouse_state",
                              "message": "message"
                            }
                          ],
                          "websocket_url": "websocket_url"
                        },
                        "id": "id",
                        "object": "trading_account",
                        "provider": "hyperliquid",
                        "spot": {
                          "holdings": [
                            {
                              "average_entry_price": null,
                              "cost_basis": {
                                "amount": "amount",
                                "currency": "currency",
                                "decimals": 1,
                                "display_decimals": 1
                              },
                              "market": "market",
                              "realized_pnl": {
                                "amount": "amount",
                                "currency": "currency",
                                "decimals": 1,
                                "display_decimals": 1
                              },
                              "unrealized_pnl": {
                                "amount": "amount",
                                "currency": "currency",
                                "decimals": 1,
                                "display_decimals": 1
                              },
                              "unrealized_pnl_percentage": 1.1
                            },
                            {
                              "average_entry_price": null,
                              "cost_basis": {
                                "amount": "amount",
                                "currency": "currency",
                                "decimals": 1,
                                "display_decimals": 1
                              },
                              "market": "market",
                              "realized_pnl": {
                                "amount": "amount",
                                "currency": "currency",
                                "decimals": 1,
                                "display_decimals": 1
                              },
                              "unrealized_pnl": {
                                "amount": "amount",
                                "currency": "currency",
                                "decimals": 1,
                                "display_decimals": 1
                              },
                              "unrealized_pnl_percentage": 1.1
                            }
                          ]
                        },
                        "user_id": "user_id"
                      },
                      "use_logo_as_opengraph_image_fallback": true,
                      "verification": {
                        "verification": {
                          "key": "value"
                        }
                      },
                      "volume_l30d_usd": 1.1,
                      "volume_usd": 1.1,
                      "wallet": {
                        "address": "address",
                        "id": "id",
                        "network": "solana"
                      },
                      "website": "website",
                      "whop_partner_enabled_at": "whop_partner_enabled_at"
                    },
                    {
                      "ads_spend_usd": 1.1,
                      "average_review_rating": 1.1,
                      "balances": [
                        {
                          "balance": "balance",
                          "breakdown": {
                            "available": "available",
                            "finishing_settlement": "finishing_settlement",
                            "in_transit": "in_transit",
                            "pending": "pending",
                            "pending_settlements": [
                              {
                                "amount": "amount",
                                "date": "date"
                              },
                              {
                                "amount": "amount",
                                "date": "date"
                              }
                            ],
                            "perps": "perps",
                            "reserve": "reserve"
                          },
                          "icon_url": "icon_url",
                          "name": "name",
                          "price_usd": 1.1,
                          "symbol": "symbol",
                          "value_usd": "value_usd"
                        },
                        {
                          "balance": "balance",
                          "breakdown": {
                            "available": "available",
                            "finishing_settlement": "finishing_settlement",
                            "in_transit": "in_transit",
                            "pending": "pending",
                            "pending_settlements": [
                              {
                                "amount": "amount",
                                "date": "date"
                              },
                              {
                                "amount": "amount",
                                "date": "date"
                              }
                            ],
                            "perps": "perps",
                            "reserve": "reserve"
                          },
                          "icon_url": "icon_url",
                          "name": "name",
                          "price_usd": 1.1,
                          "symbol": "symbol",
                          "value_usd": "value_usd"
                        }
                      ],
                      "banner_image_url": "banner_image_url",
                      "business_address": {
                        "business_address": {
                          "key": "value"
                        }
                      },
                      "business_name": "business_name",
                      "business_type": "business_type",
                      "can_transfer_pending_balance_to_children": true,
                      "cancellation_policy": {
                        "blurhash": "blurhash",
                        "content_type": "content_type",
                        "created_at": "created_at",
                        "duration_seconds": 1.1,
                        "filename": "filename",
                        "height": 1,
                        "id": "id",
                        "multipart_chunk_size": 1,
                        "multipart_upload_id": "multipart_upload_id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "url"
                          },
                          {
                            "part_number": 1,
                            "url": "url"
                          }
                        ],
                        "object": "object",
                        "optimized_url": "optimized_url",
                        "removed_by_moderation": true,
                        "size": 1,
                        "upload_headers": {
                          "upload_headers": {
                            "key": "value"
                          }
                        },
                        "upload_status": "pending",
                        "upload_url": "upload_url",
                        "url": "url",
                        "visibility": "public",
                        "waveform_url": "waveform_url",
                        "width": 1
                      },
                      "capabilities": {
                        "accept_bank_payments": "active",
                        "accept_bnpl_payments": "active",
                        "accept_card_payments": "active",
                        "accept_card_present_payments": "active",
                        "bank_deposit": "active",
                        "card_deposit": "active",
                        "card_issuing": "active",
                        "crypto_deposit": "active",
                        "crypto_payout": "active",
                        "instant_payout": "active",
                        "run_ads": "active",
                        "standard_payout": "active",
                        "transfer": "active"
                      },
                      "card_present_readiness": [
                        {
                          "platform": "ios",
                          "status": "unsupported",
                          "supported_countries": [
                            "supported_countries",
                            "supported_countries"
                          ]
                        },
                        {
                          "platform": "ios",
                          "status": "unsupported",
                          "supported_countries": [
                            "supported_countries",
                            "supported_countries"
                          ]
                        }
                      ],
                      "cards": {
                        "decline_reason": "compromised_identity",
                        "kind": "individual",
                        "status": "approved"
                      },
                      "collect_vat_id": true,
                      "company_formation": {
                        "documents": [
                          {
                            "id": "id",
                            "name": "name",
                            "type": "type",
                            "url": "url"
                          },
                          {
                            "id": "id",
                            "name": "name",
                            "type": "type",
                            "url": "url"
                          }
                        ],
                        "ein_registered": true,
                        "legal_name": "legal_name",
                        "signatures": {
                          "form8821": {
                            "expires_at": "expires_at",
                            "status": "pending",
                            "url": "url"
                          },
                          "ss4": {
                            "expires_at": "expires_at",
                            "status": "pending",
                            "url": "url"
                          }
                        },
                        "state_registered": true,
                        "status": "draft"
                      },
                      "country": "country",
                      "created_at": "created_at",
                      "customers_l30d": 1,
                      "deleted_at": "deleted_at",
                      "description": "description",
                      "dispute_fighter_enabled": true,
                      "dispute_rate": 1.1,
                      "economic_intelligence": true,
                      "email": "email",
                      "eula": {
                        "blurhash": "blurhash",
                        "content_type": "content_type",
                        "created_at": "created_at",
                        "duration_seconds": 1.1,
                        "filename": "filename",
                        "height": 1,
                        "id": "id",
                        "multipart_chunk_size": 1,
                        "multipart_upload_id": "multipart_upload_id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "url"
                          },
                          {
                            "part_number": 1,
                            "url": "url"
                          }
                        ],
                        "object": "object",
                        "optimized_url": "optimized_url",
                        "removed_by_moderation": true,
                        "size": 1,
                        "upload_headers": {
                          "upload_headers": {
                            "key": "value"
                          }
                        },
                        "upload_status": "pending",
                        "upload_url": "upload_url",
                        "url": "url",
                        "visibility": "public",
                        "waveform_url": "waveform_url",
                        "width": 1
                      },
                      "external_id": "external_id",
                      "financing": {
                        "application_id": "application_id",
                        "status": "requires_collection"
                      },
                      "funds_release_at": "funds_release_at",
                      "home_preferences": [
                        "hide_member_count",
                        "hide_member_count"
                      ],
                      "id": "id",
                      "industry_type": "industry_type",
                      "invoice_prefix": "invoice_prefix",
                      "level": {
                        "account_level": 1,
                        "current": 1,
                        "points": 1,
                        "points_by_source": {
                          "actions": 1,
                          "ads": 1,
                          "cards": 1,
                          "partners": 1,
                          "trading": 1
                        },
                        "resets_at": "resets_at"
                      },
                      "logo_url": "logo_url",
                      "merchant_of_record": "whop",
                      "metadata": {
                        "metadata": {
                          "key": "value"
                        }
                      },
                      "negative_balance_liability": "whop",
                      "onboarding_type": "platform",
                      "opengraph_image_url": "opengraph_image_url",
                      "opengraph_image_variant": "white",
                      "orchestration_enabled": true,
                      "other_business_description": "other_business_description",
                      "other_industry_description": "other_industry_description",
                      "owner": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      },
                      "parent_account": {
                        "fees": {
                          "fees": {
                            "fixed_fee_usd": 1.1,
                            "percentage_fee": 1.1
                          }
                        },
                        "id": "id",
                        "logo_url": "logo_url",
                        "route": "route",
                        "title": "title"
                      },
                      "partner": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "email": "email",
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "referring_account": {
                          "id": "id",
                          "title": "title"
                        },
                        "username": "username",
                        "whop_partner_verified_at": "whop_partner_verified_at"
                      },
                      "payment_controls": {
                        "checkout_limit": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "dispute_alert_auto_refund": {
                          "locked": true,
                          "threshold_usd": 1.1
                        },
                        "dispute_alert_fee_usd": 1.1,
                        "dispute_insurance": {
                          "enrolled": true,
                          "status": "calibrating"
                        },
                        "enforce_3ds": true,
                        "financing_disabled": true,
                        "high_risk_processing_fee_percentage": 1.1,
                        "payment_method_warnings": [
                          {
                            "payment_method_warnings": {
                              "key": "value"
                            }
                          },
                          {
                            "payment_method_warnings": {
                              "key": "value"
                            }
                          }
                        ],
                        "pending_auto_topup_fee_percentage": 1.1,
                        "pending_balance_delay_days": 1,
                        "reserve": {
                          "amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "hold_period_days": 1,
                          "percentage": 1.1,
                          "set_by": "whop"
                        },
                        "resolution_center_auto_refund": {
                          "card_threshold_usd": 1.1,
                          "financing_threshold_usd": 1.1,
                          "locked": true,
                          "message": "message",
                          "paypal_threshold_usd": 1.1
                        },
                        "restricted_payment_methods": [
                          "card_visa",
                          "card_visa"
                        ],
                        "undated_pending_reason": "kyc_incomplete",
                        "withdrawal_schedule": {
                          "day": 1,
                          "frequency": "manual",
                          "next_payout_date": "next_payout_date"
                        }
                      },
                      "payment_method_configuration": {
                        "disabled": [
                          "disabled",
                          "disabled"
                        ],
                        "enabled": [
                          "enabled",
                          "enabled"
                        ],
                        "include_platform_defaults": true
                      },
                      "platform_credits": [
                        {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        }
                      ],
                      "privacy_policy": {
                        "blurhash": "blurhash",
                        "content_type": "content_type",
                        "created_at": "created_at",
                        "duration_seconds": 1.1,
                        "filename": "filename",
                        "height": 1,
                        "id": "id",
                        "multipart_chunk_size": 1,
                        "multipart_upload_id": "multipart_upload_id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "url"
                          },
                          {
                            "part_number": 1,
                            "url": "url"
                          }
                        ],
                        "object": "object",
                        "optimized_url": "optimized_url",
                        "removed_by_moderation": true,
                        "size": 1,
                        "upload_headers": {
                          "upload_headers": {
                            "key": "value"
                          }
                        },
                        "upload_status": "pending",
                        "upload_url": "upload_url",
                        "url": "url",
                        "visibility": "public",
                        "waveform_url": "waveform_url",
                        "width": 1
                      },
                      "product_tax_code": {
                        "product_tax_code": {
                          "key": "value"
                        }
                      },
                      "published_reviews_count": 1,
                      "recommended_actions": [
                        {
                          "action": "theme_business",
                          "blocked_capabilities": [
                            "blocked_capabilities",
                            "blocked_capabilities"
                          ],
                          "cta": "cta",
                          "cta_label": "cta_label",
                          "description": "description",
                          "icon_url": "icon_url",
                          "impact_score": 1,
                          "reasoning": "reasoning",
                          "status": "optional",
                          "title": "title"
                        },
                        {
                          "action": "theme_business",
                          "blocked_capabilities": [
                            "blocked_capabilities",
                            "blocked_capabilities"
                          ],
                          "cta": "cta",
                          "cta_label": "cta_label",
                          "description": "description",
                          "icon_url": "icon_url",
                          "impact_score": 1,
                          "reasoning": "reasoning",
                          "status": "optional",
                          "title": "title"
                        }
                      ],
                      "reports": {
                        "direct_count": 1,
                        "total_count": 1
                      },
                      "require_2fa": true,
                      "required_actions": [
                        {
                          "action": "deposit_funds",
                          "blocked_capabilities": [
                            "blocked_capabilities",
                            "blocked_capabilities"
                          ],
                          "cta": "cta",
                          "cta_label": "cta_label",
                          "description": "description",
                          "icon_url": "icon_url",
                          "status": "required",
                          "title": "title"
                        },
                        {
                          "action": "deposit_funds",
                          "blocked_capabilities": [
                            "blocked_capabilities",
                            "blocked_capabilities"
                          ],
                          "cta": "cta",
                          "cta_label": "cta_label",
                          "description": "description",
                          "icon_url": "icon_url",
                          "status": "required",
                          "title": "title"
                        }
                      ],
                      "return_policy": {
                        "blurhash": "blurhash",
                        "content_type": "content_type",
                        "created_at": "created_at",
                        "duration_seconds": 1.1,
                        "filename": "filename",
                        "height": 1,
                        "id": "id",
                        "multipart_chunk_size": 1,
                        "multipart_upload_id": "multipart_upload_id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "url"
                          },
                          {
                            "part_number": 1,
                            "url": "url"
                          }
                        ],
                        "object": "object",
                        "optimized_url": "optimized_url",
                        "removed_by_moderation": true,
                        "size": 1,
                        "upload_headers": {
                          "upload_headers": {
                            "key": "value"
                          }
                        },
                        "upload_status": "pending",
                        "upload_url": "upload_url",
                        "url": "url",
                        "visibility": "public",
                        "waveform_url": "waveform_url",
                        "width": 1
                      },
                      "rewards": [
                        {
                          "id": "id",
                          "qualification_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "qualification_progress": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "qualification_type": "sales",
                          "reward_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "status": "in_progress"
                        },
                        {
                          "id": "id",
                          "qualification_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "qualification_progress": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "qualification_type": "sales",
                          "reward_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "status": "in_progress"
                        }
                      ],
                      "route": "route",
                      "send_customer_emails": true,
                      "shipping_policy": {
                        "blurhash": "blurhash",
                        "content_type": "content_type",
                        "created_at": "created_at",
                        "duration_seconds": 1.1,
                        "filename": "filename",
                        "height": 1,
                        "id": "id",
                        "multipart_chunk_size": 1,
                        "multipart_upload_id": "multipart_upload_id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "url"
                          },
                          {
                            "part_number": 1,
                            "url": "url"
                          }
                        ],
                        "object": "object",
                        "optimized_url": "optimized_url",
                        "removed_by_moderation": true,
                        "size": 1,
                        "upload_headers": {
                          "upload_headers": {
                            "key": "value"
                          }
                        },
                        "upload_status": "pending",
                        "upload_url": "upload_url",
                        "url": "url",
                        "visibility": "public",
                        "waveform_url": "waveform_url",
                        "width": 1
                      },
                      "show_joined_whops": true,
                      "show_reviews_dtc": true,
                      "show_user_directory": true,
                      "social_links": [
                        {
                          "id": "id",
                          "title": "title",
                          "url": "url",
                          "website": "x"
                        },
                        {
                          "id": "id",
                          "title": "title",
                          "url": "url",
                          "website": "x"
                        }
                      ],
                      "statement_descriptor": "statement_descriptor",
                      "status": "status",
                      "status_reason": "status_reason",
                      "store_page_config": {
                        "accent_color": "ruby",
                        "layout": "featured",
                        "profile_variant": "personal",
                        "whop_affiliate_link": true
                      },
                      "target_audience": "target_audience",
                      "tax_collection_enabled_states": [
                        "tax_collection_enabled_states",
                        "tax_collection_enabled_states"
                      ],
                      "tax_identifiers": [
                        {
                          "id": "id",
                          "tax_id_type": "ad_nrt",
                          "tax_id_value": "tax_id_value",
                          "validation": {
                            "reason": "invalid_format",
                            "status": "unverified"
                          }
                        },
                        {
                          "id": "id",
                          "tax_id_type": "ad_nrt",
                          "tax_id_value": "tax_id_value",
                          "validation": {
                            "reason": "invalid_format",
                            "status": "unverified"
                          }
                        }
                      ],
                      "tax_remitted_by": "whop",
                      "tax_type": "inclusive",
                      "terms_of_service": {
                        "blurhash": "blurhash",
                        "content_type": "content_type",
                        "created_at": "created_at",
                        "duration_seconds": 1.1,
                        "filename": "filename",
                        "height": 1,
                        "id": "id",
                        "multipart_chunk_size": 1,
                        "multipart_upload_id": "multipart_upload_id",
                        "multipart_upload_urls": [
                          {
                            "part_number": 1,
                            "url": "url"
                          },
                          {
                            "part_number": 1,
                            "url": "url"
                          }
                        ],
                        "object": "object",
                        "optimized_url": "optimized_url",
                        "removed_by_moderation": true,
                        "size": 1,
                        "upload_headers": {
                          "upload_headers": {
                            "key": "value"
                          }
                        },
                        "upload_status": "pending",
                        "upload_url": "upload_url",
                        "url": "url",
                        "visibility": "public",
                        "waveform_url": "waveform_url",
                        "width": 1
                      },
                      "three_ds_level": "mandate_challenge",
                      "title": "title",
                      "total_earned_usd": 1.1,
                      "total_usd": "total_usd",
                      "trading": {
                        "account_id": "account_id",
                        "hyperliquid": {
                          "address": "address",
                          "depositable": "depositable",
                          "margin_summary": {
                            "account_value": {
                              "amount": "amount",
                              "currency": "currency",
                              "decimals": 1,
                              "display_decimals": 1
                            },
                            "total_margin_used": {
                              "amount": "amount",
                              "currency": "currency",
                              "decimals": 1,
                              "display_decimals": 1
                            },
                            "total_position_notional": {
                              "amount": "amount",
                              "currency": "currency",
                              "decimals": 1,
                              "display_decimals": 1
                            },
                            "withdrawable": {
                              "amount": "amount",
                              "currency": "currency",
                              "decimals": 1,
                              "display_decimals": 1
                            }
                          },
                          "positions": [],
                          "websocket_subscriptions": [
                            {
                              "channel": "clearinghouse_state",
                              "message": "message"
                            },
                            {
                              "channel": "clearinghouse_state",
                              "message": "message"
                            }
                          ],
                          "websocket_url": "websocket_url"
                        },
                        "id": "id",
                        "object": "trading_account",
                        "provider": "hyperliquid",
                        "spot": {
                          "holdings": [
                            {
                              "average_entry_price": null,
                              "cost_basis": {
                                "amount": "amount",
                                "currency": "currency",
                                "decimals": 1,
                                "display_decimals": 1
                              },
                              "market": "market",
                              "realized_pnl": {
                                "amount": "amount",
                                "currency": "currency",
                                "decimals": 1,
                                "display_decimals": 1
                              },
                              "unrealized_pnl": {
                                "amount": "amount",
                                "currency": "currency",
                                "decimals": 1,
                                "display_decimals": 1
                              },
                              "unrealized_pnl_percentage": 1.1
                            },
                            {
                              "average_entry_price": null,
                              "cost_basis": {
                                "amount": "amount",
                                "currency": "currency",
                                "decimals": 1,
                                "display_decimals": 1
                              },
                              "market": "market",
                              "realized_pnl": {
                                "amount": "amount",
                                "currency": "currency",
                                "decimals": 1,
                                "display_decimals": 1
                              },
                              "unrealized_pnl": {
                                "amount": "amount",
                                "currency": "currency",
                                "decimals": 1,
                                "display_decimals": 1
                              },
                              "unrealized_pnl_percentage": 1.1
                            }
                          ]
                        },
                        "user_id": "user_id"
                      },
                      "use_logo_as_opengraph_image_fallback": true,
                      "verification": {
                        "verification": {
                          "key": "value"
                        }
                      },
                      "volume_l30d_usd": 1.1,
                      "volume_usd": 1.1,
                      "wallet": {
                        "address": "address",
                        "id": "id",
                        "network": "solana"
                      },
                      "website": "website",
                      "whop_partner_enabled_at": "whop_partner_enabled_at"
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": true,
                    "has_previous_page": true,
                    "start_cursor": "start_cursor"
                  }
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ListAccountsResponse(
            data: [
                Account(
                    adsSpendUsd: Nullable<Double>.value(1.1),
                    averageReviewRating: 1.1,
                    balances: [
                        AccountBalanceToken(
                            balance: "balance",
                            breakdown: AccountBalanceBreakdown(
                                available: "available",
                                finishingSettlement: "finishing_settlement",
                                inTransit: "in_transit",
                                pending: "pending",
                                pendingSettlements: [
                                    AccountBalanceSettlement(
                                        amount: "amount",
                                        date: "date"
                                    ),
                                    AccountBalanceSettlement(
                                        amount: "amount",
                                        date: "date"
                                    )
                                ],
                                perps: "perps",
                                reserve: "reserve"
                            ),
                            iconUrl: Nullable<String>.value("icon_url"),
                            name: "name",
                            priceUsd: Nullable<Double>.value(1.1),
                            symbol: "symbol",
                            valueUsd: Nullable<String>.value("value_usd")
                        ),
                        AccountBalanceToken(
                            balance: "balance",
                            breakdown: AccountBalanceBreakdown(
                                available: "available",
                                finishingSettlement: "finishing_settlement",
                                inTransit: "in_transit",
                                pending: "pending",
                                pendingSettlements: [
                                    AccountBalanceSettlement(
                                        amount: "amount",
                                        date: "date"
                                    ),
                                    AccountBalanceSettlement(
                                        amount: "amount",
                                        date: "date"
                                    )
                                ],
                                perps: "perps",
                                reserve: "reserve"
                            ),
                            iconUrl: Nullable<String>.value("icon_url"),
                            name: "name",
                            priceUsd: Nullable<Double>.value(1.1),
                            symbol: "symbol",
                            valueUsd: Nullable<String>.value("value_usd")
                        )
                    ],
                    bannerImageUrl: Nullable<String>.value("banner_image_url"),
                    businessAddress: Nullable<[String: JSONValue]>.value([
                        "business_address": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    businessName: Nullable<String>.value("business_name"),
                    businessType: Nullable<String>.value("business_type"),
                    canTransferPendingBalanceToChildren: true,
                    cancellationPolicy: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("blurhash"),
                        contentType: Nullable<String>.value("content_type"),
                        createdAt: "created_at",
                        durationSeconds: Nullable<Double>.value(1.1),
                        filename: Nullable<String>.value("filename"),
                        height: Nullable<Int>.value(1),
                        id: "id",
                        multipartChunkSize: Optional(Nullable<Int>.value(1)),
                        multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            ),
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            )
                        ])),
                        object: "object",
                        optimizedUrl: Nullable<String>.value("optimized_url"),
                        removedByModeration: true,
                        size: Nullable<Int>.value(1),
                        uploadHeaders: Optional([
                            "upload_headers": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("upload_url")),
                        url: Nullable<String>.value("url"),
                        visibility: FileVisibility.public,
                        waveformUrl: Nullable<String>.value("waveform_url"),
                        width: Nullable<Int>.value(1)
                    )),
                    capabilities: Nullable<AccountCapabilities>.value(AccountCapabilities(
                        acceptBankPayments: AccountCapabilitiesAcceptBankPayments.active,
                        acceptBnplPayments: AccountCapabilitiesAcceptBnplPayments.active,
                        acceptCardPayments: AccountCapabilitiesAcceptCardPayments.active,
                        acceptCardPresentPayments: AccountCapabilitiesAcceptCardPresentPayments.active,
                        bankDeposit: AccountCapabilitiesBankDeposit.active,
                        cardDeposit: AccountCapabilitiesCardDeposit.active,
                        cardIssuing: AccountCapabilitiesCardIssuing.active,
                        cryptoDeposit: AccountCapabilitiesCryptoDeposit.active,
                        cryptoPayout: AccountCapabilitiesCryptoPayout.active,
                        instantPayout: AccountCapabilitiesInstantPayout.active,
                        runAds: AccountCapabilitiesRunAds.active,
                        standardPayout: AccountCapabilitiesStandardPayout.active,
                        transfer: AccountCapabilitiesTransfer.active
                    )),
                    cardPresentReadiness: Nullable<[AccountCardPresentReadiness]>.value([
                        AccountCardPresentReadiness(
                            platform: AccountCardPresentReadinessPlatform.ios,
                            status: AccountCardPresentReadinessStatus.unsupported,
                            supportedCountries: [
                                "supported_countries",
                                "supported_countries"
                            ]
                        ),
                        AccountCardPresentReadiness(
                            platform: AccountCardPresentReadinessPlatform.ios,
                            status: AccountCardPresentReadinessStatus.unsupported,
                            supportedCountries: [
                                "supported_countries",
                                "supported_countries"
                            ]
                        )
                    ]),
                    cards: Nullable<AccountCards>.value(AccountCards(
                        declineReason: Nullable<AccountCardsDeclineReason>.value(AccountCardsDeclineReason.compromisedIdentity),
                        kind: Nullable<AccountCardsKind>.value(AccountCardsKind.individual),
                        status: AccountCardsStatus.approved
                    )),
                    collectVatId: true,
                    companyFormation: AccountCompanyFormation(
                        documents: Optional([
                            AccountCompanyFormationDocument(
                                id: "id",
                                name: "name",
                                type: "type",
                                url: "url"
                            ),
                            AccountCompanyFormationDocument(
                                id: "id",
                                name: "name",
                                type: "type",
                                url: "url"
                            )
                        ]),
                        einRegistered: Optional(true),
                        legalName: Optional(Nullable<String>.value("legal_name")),
                        signatures: Optional(AccountCompanyFormationSignatures(
                            form8821: Optional(AccountCompanyFormationSignatureRequest(
                                expiresAt: Optional("expires_at"),
                                status: AccountCompanyFormationSignatureRequestStatus.pending,
                                url: Optional("url")
                            )),
                            ss4: Optional(AccountCompanyFormationSignatureRequest(
                                expiresAt: Optional("expires_at"),
                                status: AccountCompanyFormationSignatureRequestStatus.pending,
                                url: Optional("url")
                            ))
                        )),
                        stateRegistered: Optional(true),
                        status: Optional(AccountCompanyFormationStatus.draft)
                    ),
                    country: Nullable<String>.value("country"),
                    createdAt: "created_at",
                    customersL30D: Nullable<Int>.value(1),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    description: Nullable<String>.value("description"),
                    disputeFighterEnabled: true,
                    disputeRate: Nullable<Double>.value(1.1),
                    economicIntelligence: true,
                    email: Nullable<String>.value("email"),
                    eula: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("blurhash"),
                        contentType: Nullable<String>.value("content_type"),
                        createdAt: "created_at",
                        durationSeconds: Nullable<Double>.value(1.1),
                        filename: Nullable<String>.value("filename"),
                        height: Nullable<Int>.value(1),
                        id: "id",
                        multipartChunkSize: Optional(Nullable<Int>.value(1)),
                        multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            ),
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            )
                        ])),
                        object: "object",
                        optimizedUrl: Nullable<String>.value("optimized_url"),
                        removedByModeration: true,
                        size: Nullable<Int>.value(1),
                        uploadHeaders: Optional([
                            "upload_headers": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("upload_url")),
                        url: Nullable<String>.value("url"),
                        visibility: FileVisibility.public,
                        waveformUrl: Nullable<String>.value("waveform_url"),
                        width: Nullable<Int>.value(1)
                    )),
                    externalId: Nullable<String>.value("external_id"),
                    financing: Nullable<AccountFinancing>.value(AccountFinancing(
                        applicationId: "application_id",
                        status: AccountFinancingStatus.requiresCollection
                    )),
                    fundsReleaseAt: Nullable<String>.value("funds_release_at"),
                    homePreferences: [
                        AccountHomePreferencesItem.hideMemberCount,
                        AccountHomePreferencesItem.hideMemberCount
                    ],
                    id: "id",
                    industryType: Nullable<String>.value("industry_type"),
                    invoicePrefix: Nullable<String>.value("invoice_prefix"),
                    level: Nullable<AccountLevel>.value(AccountLevel(
                        accountLevel: 1,
                        current: 1,
                        points: 1,
                        pointsBySource: OwnerLevelPoints(
                            actions: 1,
                            ads: 1,
                            cards: 1,
                            partners: 1,
                            trading: 1
                        ),
                        resetsAt: "resets_at"
                    )),
                    logoUrl: Nullable<String>.value("logo_url"),
                    merchantOfRecord: Nullable<AccountMerchantOfRecord>.value(AccountMerchantOfRecord.whop),
                    metadata: [
                        "metadata": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    negativeBalanceLiability: Nullable<AccountNegativeBalanceLiability>.value(AccountNegativeBalanceLiability.whop),
                    onboardingType: Nullable<AccountOnboardingType>.value(AccountOnboardingType.platform),
                    opengraphImageUrl: Nullable<String>.value("opengraph_image_url"),
                    opengraphImageVariant: Nullable<AccountOpengraphImageVariant>.value(AccountOpengraphImageVariant.white),
                    orchestrationEnabled: true,
                    otherBusinessDescription: Nullable<String>.value("other_business_description"),
                    otherIndustryDescription: Nullable<String>.value("other_industry_description"),
                    owner: UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    ),
                    parentAccount: Nullable<AccountParent>.value(AccountParent(
                        fees: Optional([
                            "fees": AccountParentFeesValue(
                                fixedFeeUsd: 1.1,
                                percentageFee: 1.1
                            )
                        ]),
                        id: "id",
                        logoUrl: Nullable<String>.value("logo_url"),
                        route: "route",
                        title: "title"
                    )),
                    partner: Optional(Nullable<AccountPartner>.value(AccountPartner(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        email: Nullable<String>.value("email"),
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                            id: "id",
                            title: "title"
                        )),
                        username: "username",
                        whopPartnerVerifiedAt: Nullable<String>.value("whop_partner_verified_at")
                    ))),
                    paymentControls: Nullable<AccountPaymentControls>.value(AccountPaymentControls(
                        checkoutLimit: Nullable<Money>.value(Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )),
                        disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl(
                            locked: true,
                            thresholdUsd: Nullable<Double>.value(1.1)
                        ),
                        disputeAlertFeeUsd: Nullable<Double>.value(1.1),
                        disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                            enrolled: true,
                            status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
                        )),
                        enforce3Ds: true,
                        financingDisabled: true,
                        highRiskProcessingFeePercentage: 1.1,
                        paymentMethodWarnings: [
                            [
                                "payment_method_warnings": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ],
                            [
                                "payment_method_warnings": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]
                        ],
                        pendingAutoTopupFeePercentage: 1.1,
                        pendingBalanceDelayDays: 1,
                        reserve: AccountReserveControl(
                            amount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            holdPeriodDays: 1,
                            percentage: Nullable<Double>.value(1.1),
                            setBy: AccountReserveControlSetBy.whop
                        ),
                        resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl(
                            cardThresholdUsd: Nullable<Double>.value(1.1),
                            financingThresholdUsd: Nullable<Double>.value(1.1),
                            locked: true,
                            message: Nullable<String>.value("message"),
                            paypalThresholdUsd: Nullable<Double>.value(1.1)
                        ),
                        restrictedPaymentMethods: [
                            AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa,
                            AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa
                        ],
                        undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>.value(AccountPaymentControlsUndatedPendingReason.kycIncomplete),
                        withdrawalSchedule: AccountWithdrawalScheduleControl(
                            day: Nullable<Int>.value(1),
                            frequency: AccountWithdrawalScheduleControlFrequency.manual,
                            nextPayoutDate: Nullable<String>.value("next_payout_date")
                        )
                    )),
                    paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                        disabled: [
                            "disabled",
                            "disabled"
                        ],
                        enabled: [
                            "enabled",
                            "enabled"
                        ],
                        includePlatformDefaults: true
                    )),
                    platformCredits: [
                        Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )
                    ],
                    privacyPolicy: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("blurhash"),
                        contentType: Nullable<String>.value("content_type"),
                        createdAt: "created_at",
                        durationSeconds: Nullable<Double>.value(1.1),
                        filename: Nullable<String>.value("filename"),
                        height: Nullable<Int>.value(1),
                        id: "id",
                        multipartChunkSize: Optional(Nullable<Int>.value(1)),
                        multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            ),
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            )
                        ])),
                        object: "object",
                        optimizedUrl: Nullable<String>.value("optimized_url"),
                        removedByModeration: true,
                        size: Nullable<Int>.value(1),
                        uploadHeaders: Optional([
                            "upload_headers": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("upload_url")),
                        url: Nullable<String>.value("url"),
                        visibility: FileVisibility.public,
                        waveformUrl: Nullable<String>.value("waveform_url"),
                        width: Nullable<Int>.value(1)
                    )),
                    productTaxCode: Nullable<[String: JSONValue]>.value([
                        "product_tax_code": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    publishedReviewsCount: 1,
                    recommendedActions: Nullable<[AccountRecommendedAction]>.value([
                        AccountRecommendedAction(
                            action: AccountRecommendedActionAction.themeBusiness,
                            blockedCapabilities: [
                                "blocked_capabilities",
                                "blocked_capabilities"
                            ],
                            cta: "cta",
                            ctaLabel: "cta_label",
                            description: "description",
                            iconUrl: Nullable<String>.value("icon_url"),
                            impactScore: Nullable<Int>.value(1),
                            reasoning: Nullable<String>.value("reasoning"),
                            status: AccountRecommendedActionStatus.optional,
                            title: "title"
                        ),
                        AccountRecommendedAction(
                            action: AccountRecommendedActionAction.themeBusiness,
                            blockedCapabilities: [
                                "blocked_capabilities",
                                "blocked_capabilities"
                            ],
                            cta: "cta",
                            ctaLabel: "cta_label",
                            description: "description",
                            iconUrl: Nullable<String>.value("icon_url"),
                            impactScore: Nullable<Int>.value(1),
                            reasoning: Nullable<String>.value("reasoning"),
                            status: AccountRecommendedActionStatus.optional,
                            title: "title"
                        )
                    ]),
                    reports: Optional(TeamReports(
                        directCount: 1,
                        totalCount: 1
                    )),
                    require2Fa: true,
                    requiredActions: Nullable<[AccountRequiredAction]>.value([
                        AccountRequiredAction(
                            action: AccountRequiredActionAction.depositFunds,
                            blockedCapabilities: [
                                "blocked_capabilities",
                                "blocked_capabilities"
                            ],
                            cta: Nullable<String>.value("cta"),
                            ctaLabel: "cta_label",
                            description: "description",
                            iconUrl: Nullable<String>.value("icon_url"),
                            status: AccountRequiredActionStatus.required,
                            title: "title"
                        ),
                        AccountRequiredAction(
                            action: AccountRequiredActionAction.depositFunds,
                            blockedCapabilities: [
                                "blocked_capabilities",
                                "blocked_capabilities"
                            ],
                            cta: Nullable<String>.value("cta"),
                            ctaLabel: "cta_label",
                            description: "description",
                            iconUrl: Nullable<String>.value("icon_url"),
                            status: AccountRequiredActionStatus.required,
                            title: "title"
                        )
                    ]),
                    returnPolicy: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("blurhash"),
                        contentType: Nullable<String>.value("content_type"),
                        createdAt: "created_at",
                        durationSeconds: Nullable<Double>.value(1.1),
                        filename: Nullable<String>.value("filename"),
                        height: Nullable<Int>.value(1),
                        id: "id",
                        multipartChunkSize: Optional(Nullable<Int>.value(1)),
                        multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            ),
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            )
                        ])),
                        object: "object",
                        optimizedUrl: Nullable<String>.value("optimized_url"),
                        removedByModeration: true,
                        size: Nullable<Int>.value(1),
                        uploadHeaders: Optional([
                            "upload_headers": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("upload_url")),
                        url: Nullable<String>.value("url"),
                        visibility: FileVisibility.public,
                        waveformUrl: Nullable<String>.value("waveform_url"),
                        width: Nullable<Int>.value(1)
                    )),
                    rewards: Optional([
                        AccountPartnerReward(
                            id: "id",
                            qualificationAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            qualificationProgress: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            qualificationType: AccountPartnerRewardQualificationType.sales,
                            rewardAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            status: AccountPartnerRewardStatus.inProgress
                        ),
                        AccountPartnerReward(
                            id: "id",
                            qualificationAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            qualificationProgress: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            qualificationType: AccountPartnerRewardQualificationType.sales,
                            rewardAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            status: AccountPartnerRewardStatus.inProgress
                        )
                    ]),
                    route: "route",
                    sendCustomerEmails: true,
                    shippingPolicy: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("blurhash"),
                        contentType: Nullable<String>.value("content_type"),
                        createdAt: "created_at",
                        durationSeconds: Nullable<Double>.value(1.1),
                        filename: Nullable<String>.value("filename"),
                        height: Nullable<Int>.value(1),
                        id: "id",
                        multipartChunkSize: Optional(Nullable<Int>.value(1)),
                        multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            ),
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            )
                        ])),
                        object: "object",
                        optimizedUrl: Nullable<String>.value("optimized_url"),
                        removedByModeration: true,
                        size: Nullable<Int>.value(1),
                        uploadHeaders: Optional([
                            "upload_headers": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("upload_url")),
                        url: Nullable<String>.value("url"),
                        visibility: FileVisibility.public,
                        waveformUrl: Nullable<String>.value("waveform_url"),
                        width: Nullable<Int>.value(1)
                    )),
                    showJoinedWhops: true,
                    showReviewsDtc: true,
                    showUserDirectory: true,
                    socialLinks: [
                        AccountSocialLink(
                            id: "id",
                            title: Nullable<String>.value("title"),
                            url: "url",
                            website: AccountSocialLinkWebsite.x
                        ),
                        AccountSocialLink(
                            id: "id",
                            title: Nullable<String>.value("title"),
                            url: "url",
                            website: AccountSocialLinkWebsite.x
                        )
                    ],
                    statementDescriptor: Nullable<String>.value("statement_descriptor"),
                    status: Nullable<String>.value("status"),
                    statusReason: Nullable<String>.value("status_reason"),
                    storePageConfig: AccountStorePageConfig(
                        accentColor: Nullable<AccountStorePageConfigAccentColor>.value(AccountStorePageConfigAccentColor.ruby),
                        layout: Nullable<AccountStorePageConfigLayout>.value(AccountStorePageConfigLayout.featured),
                        profileVariant: Nullable<AccountStorePageConfigProfileVariant>.value(AccountStorePageConfigProfileVariant.personal),
                        whopAffiliateLink: true
                    ),
                    targetAudience: Nullable<String>.value("target_audience"),
                    taxCollectionEnabledStates: [
                        "tax_collection_enabled_states",
                        "tax_collection_enabled_states"
                    ],
                    taxIdentifiers: [
                        AccountTaxIdentifier(
                            id: "id",
                            taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                            taxIdValue: "tax_id_value",
                            validation: AccountTaxValidation(
                                reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                                status: AccountTaxValidationStatus.unverified
                            )
                        ),
                        AccountTaxIdentifier(
                            id: "id",
                            taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                            taxIdValue: "tax_id_value",
                            validation: AccountTaxValidation(
                                reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                                status: AccountTaxValidationStatus.unverified
                            )
                        )
                    ],
                    taxRemittedBy: Nullable<AccountTaxRemittedBy>.value(AccountTaxRemittedBy.whop),
                    taxType: Nullable<AccountTaxType>.value(AccountTaxType.inclusive),
                    termsOfService: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("blurhash"),
                        contentType: Nullable<String>.value("content_type"),
                        createdAt: "created_at",
                        durationSeconds: Nullable<Double>.value(1.1),
                        filename: Nullable<String>.value("filename"),
                        height: Nullable<Int>.value(1),
                        id: "id",
                        multipartChunkSize: Optional(Nullable<Int>.value(1)),
                        multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            ),
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            )
                        ])),
                        object: "object",
                        optimizedUrl: Nullable<String>.value("optimized_url"),
                        removedByModeration: true,
                        size: Nullable<Int>.value(1),
                        uploadHeaders: Optional([
                            "upload_headers": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("upload_url")),
                        url: Nullable<String>.value("url"),
                        visibility: FileVisibility.public,
                        waveformUrl: Nullable<String>.value("waveform_url"),
                        width: Nullable<Int>.value(1)
                    )),
                    threeDsLevel: Nullable<AccountThreeDsLevel>.value(AccountThreeDsLevel.mandateChallenge),
                    title: "title",
                    totalEarnedUsd: Nullable<Double>.value(1.1),
                    totalUsd: Nullable<String>.value("total_usd"),
                    trading: Nullable<TradingAccount>.value(TradingAccount(
                        accountId: Nullable<String>.value("account_id"),
                        hyperliquid: Nullable<TradingHyperliquidAccount>.value(TradingHyperliquidAccount(
                            address: "address",
                            depositable: Nullable<String>.value("depositable"),
                            marginSummary: Nullable<TradingMarginSummary>.value(TradingMarginSummary(
                                accountValue: Money(
                                    amount: "amount",
                                    currency: "currency",
                                    decimals: 1,
                                    displayDecimals: 1
                                ),
                                totalMarginUsed: Money(
                                    amount: "amount",
                                    currency: "currency",
                                    decimals: 1,
                                    displayDecimals: 1
                                ),
                                totalPositionNotional: Money(
                                    amount: "amount",
                                    currency: "currency",
                                    decimals: 1,
                                    displayDecimals: 1
                                ),
                                withdrawable: Money(
                                    amount: "amount",
                                    currency: "currency",
                                    decimals: 1,
                                    displayDecimals: 1
                                )
                            )),
                            positions: Nullable<[TradingPosition]>.value([]),
                            websocketSubscriptions: [
                                TradingWebsocketSubscription(
                                    channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                                    message: "message"
                                ),
                                TradingWebsocketSubscription(
                                    channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                                    message: "message"
                                )
                            ],
                            websocketUrl: "websocket_url"
                        )),
                        id: "id",
                        object: TradingAccountObject.tradingAccount,
                        provider: TradingAccountProvider.hyperliquid,
                        spot: Nullable<TradingSpotAccount>.value(TradingSpotAccount(
                            holdings: [
                                TradingSpotHolding(
                                    averageEntryPrice: .null,
                                    costBasis: Money(
                                        amount: "amount",
                                        currency: "currency",
                                        decimals: 1,
                                        displayDecimals: 1
                                    ),
                                    market: "market",
                                    realizedPnl: Money(
                                        amount: "amount",
                                        currency: "currency",
                                        decimals: 1,
                                        displayDecimals: 1
                                    ),
                                    unrealizedPnl: Money(
                                        amount: "amount",
                                        currency: "currency",
                                        decimals: 1,
                                        displayDecimals: 1
                                    ),
                                    unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                                ),
                                TradingSpotHolding(
                                    averageEntryPrice: .null,
                                    costBasis: Money(
                                        amount: "amount",
                                        currency: "currency",
                                        decimals: 1,
                                        displayDecimals: 1
                                    ),
                                    market: "market",
                                    realizedPnl: Money(
                                        amount: "amount",
                                        currency: "currency",
                                        decimals: 1,
                                        displayDecimals: 1
                                    ),
                                    unrealizedPnl: Money(
                                        amount: "amount",
                                        currency: "currency",
                                        decimals: 1,
                                        displayDecimals: 1
                                    ),
                                    unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                                )
                            ]
                        )),
                        userId: Nullable<String>.value("user_id")
                    )),
                    useLogoAsOpengraphImageFallback: true,
                    verification: [
                        "verification": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    volumeL30DUsd: Nullable<Double>.value(1.1),
                    volumeUsd: Nullable<Double>.value(1.1),
                    wallet: Nullable<AccountWallet>.value(AccountWallet(
                        address: "address",
                        id: "id",
                        network: AccountWalletNetwork.solana
                    )),
                    website: Nullable<String>.value("website"),
                    whopPartnerEnabledAt: Optional(Nullable<String>.value("whop_partner_enabled_at"))
                ),
                Account(
                    adsSpendUsd: Nullable<Double>.value(1.1),
                    averageReviewRating: 1.1,
                    balances: [
                        AccountBalanceToken(
                            balance: "balance",
                            breakdown: AccountBalanceBreakdown(
                                available: "available",
                                finishingSettlement: "finishing_settlement",
                                inTransit: "in_transit",
                                pending: "pending",
                                pendingSettlements: [
                                    AccountBalanceSettlement(
                                        amount: "amount",
                                        date: "date"
                                    ),
                                    AccountBalanceSettlement(
                                        amount: "amount",
                                        date: "date"
                                    )
                                ],
                                perps: "perps",
                                reserve: "reserve"
                            ),
                            iconUrl: Nullable<String>.value("icon_url"),
                            name: "name",
                            priceUsd: Nullable<Double>.value(1.1),
                            symbol: "symbol",
                            valueUsd: Nullable<String>.value("value_usd")
                        ),
                        AccountBalanceToken(
                            balance: "balance",
                            breakdown: AccountBalanceBreakdown(
                                available: "available",
                                finishingSettlement: "finishing_settlement",
                                inTransit: "in_transit",
                                pending: "pending",
                                pendingSettlements: [
                                    AccountBalanceSettlement(
                                        amount: "amount",
                                        date: "date"
                                    ),
                                    AccountBalanceSettlement(
                                        amount: "amount",
                                        date: "date"
                                    )
                                ],
                                perps: "perps",
                                reserve: "reserve"
                            ),
                            iconUrl: Nullable<String>.value("icon_url"),
                            name: "name",
                            priceUsd: Nullable<Double>.value(1.1),
                            symbol: "symbol",
                            valueUsd: Nullable<String>.value("value_usd")
                        )
                    ],
                    bannerImageUrl: Nullable<String>.value("banner_image_url"),
                    businessAddress: Nullable<[String: JSONValue]>.value([
                        "business_address": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    businessName: Nullable<String>.value("business_name"),
                    businessType: Nullable<String>.value("business_type"),
                    canTransferPendingBalanceToChildren: true,
                    cancellationPolicy: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("blurhash"),
                        contentType: Nullable<String>.value("content_type"),
                        createdAt: "created_at",
                        durationSeconds: Nullable<Double>.value(1.1),
                        filename: Nullable<String>.value("filename"),
                        height: Nullable<Int>.value(1),
                        id: "id",
                        multipartChunkSize: Optional(Nullable<Int>.value(1)),
                        multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            ),
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            )
                        ])),
                        object: "object",
                        optimizedUrl: Nullable<String>.value("optimized_url"),
                        removedByModeration: true,
                        size: Nullable<Int>.value(1),
                        uploadHeaders: Optional([
                            "upload_headers": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("upload_url")),
                        url: Nullable<String>.value("url"),
                        visibility: FileVisibility.public,
                        waveformUrl: Nullable<String>.value("waveform_url"),
                        width: Nullable<Int>.value(1)
                    )),
                    capabilities: Nullable<AccountCapabilities>.value(AccountCapabilities(
                        acceptBankPayments: AccountCapabilitiesAcceptBankPayments.active,
                        acceptBnplPayments: AccountCapabilitiesAcceptBnplPayments.active,
                        acceptCardPayments: AccountCapabilitiesAcceptCardPayments.active,
                        acceptCardPresentPayments: AccountCapabilitiesAcceptCardPresentPayments.active,
                        bankDeposit: AccountCapabilitiesBankDeposit.active,
                        cardDeposit: AccountCapabilitiesCardDeposit.active,
                        cardIssuing: AccountCapabilitiesCardIssuing.active,
                        cryptoDeposit: AccountCapabilitiesCryptoDeposit.active,
                        cryptoPayout: AccountCapabilitiesCryptoPayout.active,
                        instantPayout: AccountCapabilitiesInstantPayout.active,
                        runAds: AccountCapabilitiesRunAds.active,
                        standardPayout: AccountCapabilitiesStandardPayout.active,
                        transfer: AccountCapabilitiesTransfer.active
                    )),
                    cardPresentReadiness: Nullable<[AccountCardPresentReadiness]>.value([
                        AccountCardPresentReadiness(
                            platform: AccountCardPresentReadinessPlatform.ios,
                            status: AccountCardPresentReadinessStatus.unsupported,
                            supportedCountries: [
                                "supported_countries",
                                "supported_countries"
                            ]
                        ),
                        AccountCardPresentReadiness(
                            platform: AccountCardPresentReadinessPlatform.ios,
                            status: AccountCardPresentReadinessStatus.unsupported,
                            supportedCountries: [
                                "supported_countries",
                                "supported_countries"
                            ]
                        )
                    ]),
                    cards: Nullable<AccountCards>.value(AccountCards(
                        declineReason: Nullable<AccountCardsDeclineReason>.value(AccountCardsDeclineReason.compromisedIdentity),
                        kind: Nullable<AccountCardsKind>.value(AccountCardsKind.individual),
                        status: AccountCardsStatus.approved
                    )),
                    collectVatId: true,
                    companyFormation: AccountCompanyFormation(
                        documents: Optional([
                            AccountCompanyFormationDocument(
                                id: "id",
                                name: "name",
                                type: "type",
                                url: "url"
                            ),
                            AccountCompanyFormationDocument(
                                id: "id",
                                name: "name",
                                type: "type",
                                url: "url"
                            )
                        ]),
                        einRegistered: Optional(true),
                        legalName: Optional(Nullable<String>.value("legal_name")),
                        signatures: Optional(AccountCompanyFormationSignatures(
                            form8821: Optional(AccountCompanyFormationSignatureRequest(
                                expiresAt: Optional("expires_at"),
                                status: AccountCompanyFormationSignatureRequestStatus.pending,
                                url: Optional("url")
                            )),
                            ss4: Optional(AccountCompanyFormationSignatureRequest(
                                expiresAt: Optional("expires_at"),
                                status: AccountCompanyFormationSignatureRequestStatus.pending,
                                url: Optional("url")
                            ))
                        )),
                        stateRegistered: Optional(true),
                        status: Optional(AccountCompanyFormationStatus.draft)
                    ),
                    country: Nullable<String>.value("country"),
                    createdAt: "created_at",
                    customersL30D: Nullable<Int>.value(1),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    description: Nullable<String>.value("description"),
                    disputeFighterEnabled: true,
                    disputeRate: Nullable<Double>.value(1.1),
                    economicIntelligence: true,
                    email: Nullable<String>.value("email"),
                    eula: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("blurhash"),
                        contentType: Nullable<String>.value("content_type"),
                        createdAt: "created_at",
                        durationSeconds: Nullable<Double>.value(1.1),
                        filename: Nullable<String>.value("filename"),
                        height: Nullable<Int>.value(1),
                        id: "id",
                        multipartChunkSize: Optional(Nullable<Int>.value(1)),
                        multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            ),
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            )
                        ])),
                        object: "object",
                        optimizedUrl: Nullable<String>.value("optimized_url"),
                        removedByModeration: true,
                        size: Nullable<Int>.value(1),
                        uploadHeaders: Optional([
                            "upload_headers": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("upload_url")),
                        url: Nullable<String>.value("url"),
                        visibility: FileVisibility.public,
                        waveformUrl: Nullable<String>.value("waveform_url"),
                        width: Nullable<Int>.value(1)
                    )),
                    externalId: Nullable<String>.value("external_id"),
                    financing: Nullable<AccountFinancing>.value(AccountFinancing(
                        applicationId: "application_id",
                        status: AccountFinancingStatus.requiresCollection
                    )),
                    fundsReleaseAt: Nullable<String>.value("funds_release_at"),
                    homePreferences: [
                        AccountHomePreferencesItem.hideMemberCount,
                        AccountHomePreferencesItem.hideMemberCount
                    ],
                    id: "id",
                    industryType: Nullable<String>.value("industry_type"),
                    invoicePrefix: Nullable<String>.value("invoice_prefix"),
                    level: Nullable<AccountLevel>.value(AccountLevel(
                        accountLevel: 1,
                        current: 1,
                        points: 1,
                        pointsBySource: OwnerLevelPoints(
                            actions: 1,
                            ads: 1,
                            cards: 1,
                            partners: 1,
                            trading: 1
                        ),
                        resetsAt: "resets_at"
                    )),
                    logoUrl: Nullable<String>.value("logo_url"),
                    merchantOfRecord: Nullable<AccountMerchantOfRecord>.value(AccountMerchantOfRecord.whop),
                    metadata: [
                        "metadata": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    negativeBalanceLiability: Nullable<AccountNegativeBalanceLiability>.value(AccountNegativeBalanceLiability.whop),
                    onboardingType: Nullable<AccountOnboardingType>.value(AccountOnboardingType.platform),
                    opengraphImageUrl: Nullable<String>.value("opengraph_image_url"),
                    opengraphImageVariant: Nullable<AccountOpengraphImageVariant>.value(AccountOpengraphImageVariant.white),
                    orchestrationEnabled: true,
                    otherBusinessDescription: Nullable<String>.value("other_business_description"),
                    otherIndustryDescription: Nullable<String>.value("other_industry_description"),
                    owner: UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    ),
                    parentAccount: Nullable<AccountParent>.value(AccountParent(
                        fees: Optional([
                            "fees": AccountParentFeesValue(
                                fixedFeeUsd: 1.1,
                                percentageFee: 1.1
                            )
                        ]),
                        id: "id",
                        logoUrl: Nullable<String>.value("logo_url"),
                        route: "route",
                        title: "title"
                    )),
                    partner: Optional(Nullable<AccountPartner>.value(AccountPartner(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        email: Nullable<String>.value("email"),
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                            id: "id",
                            title: "title"
                        )),
                        username: "username",
                        whopPartnerVerifiedAt: Nullable<String>.value("whop_partner_verified_at")
                    ))),
                    paymentControls: Nullable<AccountPaymentControls>.value(AccountPaymentControls(
                        checkoutLimit: Nullable<Money>.value(Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )),
                        disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl(
                            locked: true,
                            thresholdUsd: Nullable<Double>.value(1.1)
                        ),
                        disputeAlertFeeUsd: Nullable<Double>.value(1.1),
                        disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                            enrolled: true,
                            status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
                        )),
                        enforce3Ds: true,
                        financingDisabled: true,
                        highRiskProcessingFeePercentage: 1.1,
                        paymentMethodWarnings: [
                            [
                                "payment_method_warnings": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ],
                            [
                                "payment_method_warnings": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]
                        ],
                        pendingAutoTopupFeePercentage: 1.1,
                        pendingBalanceDelayDays: 1,
                        reserve: AccountReserveControl(
                            amount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            holdPeriodDays: 1,
                            percentage: Nullable<Double>.value(1.1),
                            setBy: AccountReserveControlSetBy.whop
                        ),
                        resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl(
                            cardThresholdUsd: Nullable<Double>.value(1.1),
                            financingThresholdUsd: Nullable<Double>.value(1.1),
                            locked: true,
                            message: Nullable<String>.value("message"),
                            paypalThresholdUsd: Nullable<Double>.value(1.1)
                        ),
                        restrictedPaymentMethods: [
                            AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa,
                            AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa
                        ],
                        undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>.value(AccountPaymentControlsUndatedPendingReason.kycIncomplete),
                        withdrawalSchedule: AccountWithdrawalScheduleControl(
                            day: Nullable<Int>.value(1),
                            frequency: AccountWithdrawalScheduleControlFrequency.manual,
                            nextPayoutDate: Nullable<String>.value("next_payout_date")
                        )
                    )),
                    paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                        disabled: [
                            "disabled",
                            "disabled"
                        ],
                        enabled: [
                            "enabled",
                            "enabled"
                        ],
                        includePlatformDefaults: true
                    )),
                    platformCredits: [
                        Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )
                    ],
                    privacyPolicy: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("blurhash"),
                        contentType: Nullable<String>.value("content_type"),
                        createdAt: "created_at",
                        durationSeconds: Nullable<Double>.value(1.1),
                        filename: Nullable<String>.value("filename"),
                        height: Nullable<Int>.value(1),
                        id: "id",
                        multipartChunkSize: Optional(Nullable<Int>.value(1)),
                        multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            ),
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            )
                        ])),
                        object: "object",
                        optimizedUrl: Nullable<String>.value("optimized_url"),
                        removedByModeration: true,
                        size: Nullable<Int>.value(1),
                        uploadHeaders: Optional([
                            "upload_headers": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("upload_url")),
                        url: Nullable<String>.value("url"),
                        visibility: FileVisibility.public,
                        waveformUrl: Nullable<String>.value("waveform_url"),
                        width: Nullable<Int>.value(1)
                    )),
                    productTaxCode: Nullable<[String: JSONValue]>.value([
                        "product_tax_code": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    publishedReviewsCount: 1,
                    recommendedActions: Nullable<[AccountRecommendedAction]>.value([
                        AccountRecommendedAction(
                            action: AccountRecommendedActionAction.themeBusiness,
                            blockedCapabilities: [
                                "blocked_capabilities",
                                "blocked_capabilities"
                            ],
                            cta: "cta",
                            ctaLabel: "cta_label",
                            description: "description",
                            iconUrl: Nullable<String>.value("icon_url"),
                            impactScore: Nullable<Int>.value(1),
                            reasoning: Nullable<String>.value("reasoning"),
                            status: AccountRecommendedActionStatus.optional,
                            title: "title"
                        ),
                        AccountRecommendedAction(
                            action: AccountRecommendedActionAction.themeBusiness,
                            blockedCapabilities: [
                                "blocked_capabilities",
                                "blocked_capabilities"
                            ],
                            cta: "cta",
                            ctaLabel: "cta_label",
                            description: "description",
                            iconUrl: Nullable<String>.value("icon_url"),
                            impactScore: Nullable<Int>.value(1),
                            reasoning: Nullable<String>.value("reasoning"),
                            status: AccountRecommendedActionStatus.optional,
                            title: "title"
                        )
                    ]),
                    reports: Optional(TeamReports(
                        directCount: 1,
                        totalCount: 1
                    )),
                    require2Fa: true,
                    requiredActions: Nullable<[AccountRequiredAction]>.value([
                        AccountRequiredAction(
                            action: AccountRequiredActionAction.depositFunds,
                            blockedCapabilities: [
                                "blocked_capabilities",
                                "blocked_capabilities"
                            ],
                            cta: Nullable<String>.value("cta"),
                            ctaLabel: "cta_label",
                            description: "description",
                            iconUrl: Nullable<String>.value("icon_url"),
                            status: AccountRequiredActionStatus.required,
                            title: "title"
                        ),
                        AccountRequiredAction(
                            action: AccountRequiredActionAction.depositFunds,
                            blockedCapabilities: [
                                "blocked_capabilities",
                                "blocked_capabilities"
                            ],
                            cta: Nullable<String>.value("cta"),
                            ctaLabel: "cta_label",
                            description: "description",
                            iconUrl: Nullable<String>.value("icon_url"),
                            status: AccountRequiredActionStatus.required,
                            title: "title"
                        )
                    ]),
                    returnPolicy: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("blurhash"),
                        contentType: Nullable<String>.value("content_type"),
                        createdAt: "created_at",
                        durationSeconds: Nullable<Double>.value(1.1),
                        filename: Nullable<String>.value("filename"),
                        height: Nullable<Int>.value(1),
                        id: "id",
                        multipartChunkSize: Optional(Nullable<Int>.value(1)),
                        multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            ),
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            )
                        ])),
                        object: "object",
                        optimizedUrl: Nullable<String>.value("optimized_url"),
                        removedByModeration: true,
                        size: Nullable<Int>.value(1),
                        uploadHeaders: Optional([
                            "upload_headers": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("upload_url")),
                        url: Nullable<String>.value("url"),
                        visibility: FileVisibility.public,
                        waveformUrl: Nullable<String>.value("waveform_url"),
                        width: Nullable<Int>.value(1)
                    )),
                    rewards: Optional([
                        AccountPartnerReward(
                            id: "id",
                            qualificationAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            qualificationProgress: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            qualificationType: AccountPartnerRewardQualificationType.sales,
                            rewardAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            status: AccountPartnerRewardStatus.inProgress
                        ),
                        AccountPartnerReward(
                            id: "id",
                            qualificationAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            qualificationProgress: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            qualificationType: AccountPartnerRewardQualificationType.sales,
                            rewardAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            status: AccountPartnerRewardStatus.inProgress
                        )
                    ]),
                    route: "route",
                    sendCustomerEmails: true,
                    shippingPolicy: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("blurhash"),
                        contentType: Nullable<String>.value("content_type"),
                        createdAt: "created_at",
                        durationSeconds: Nullable<Double>.value(1.1),
                        filename: Nullable<String>.value("filename"),
                        height: Nullable<Int>.value(1),
                        id: "id",
                        multipartChunkSize: Optional(Nullable<Int>.value(1)),
                        multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            ),
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            )
                        ])),
                        object: "object",
                        optimizedUrl: Nullable<String>.value("optimized_url"),
                        removedByModeration: true,
                        size: Nullable<Int>.value(1),
                        uploadHeaders: Optional([
                            "upload_headers": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("upload_url")),
                        url: Nullable<String>.value("url"),
                        visibility: FileVisibility.public,
                        waveformUrl: Nullable<String>.value("waveform_url"),
                        width: Nullable<Int>.value(1)
                    )),
                    showJoinedWhops: true,
                    showReviewsDtc: true,
                    showUserDirectory: true,
                    socialLinks: [
                        AccountSocialLink(
                            id: "id",
                            title: Nullable<String>.value("title"),
                            url: "url",
                            website: AccountSocialLinkWebsite.x
                        ),
                        AccountSocialLink(
                            id: "id",
                            title: Nullable<String>.value("title"),
                            url: "url",
                            website: AccountSocialLinkWebsite.x
                        )
                    ],
                    statementDescriptor: Nullable<String>.value("statement_descriptor"),
                    status: Nullable<String>.value("status"),
                    statusReason: Nullable<String>.value("status_reason"),
                    storePageConfig: AccountStorePageConfig(
                        accentColor: Nullable<AccountStorePageConfigAccentColor>.value(AccountStorePageConfigAccentColor.ruby),
                        layout: Nullable<AccountStorePageConfigLayout>.value(AccountStorePageConfigLayout.featured),
                        profileVariant: Nullable<AccountStorePageConfigProfileVariant>.value(AccountStorePageConfigProfileVariant.personal),
                        whopAffiliateLink: true
                    ),
                    targetAudience: Nullable<String>.value("target_audience"),
                    taxCollectionEnabledStates: [
                        "tax_collection_enabled_states",
                        "tax_collection_enabled_states"
                    ],
                    taxIdentifiers: [
                        AccountTaxIdentifier(
                            id: "id",
                            taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                            taxIdValue: "tax_id_value",
                            validation: AccountTaxValidation(
                                reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                                status: AccountTaxValidationStatus.unverified
                            )
                        ),
                        AccountTaxIdentifier(
                            id: "id",
                            taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                            taxIdValue: "tax_id_value",
                            validation: AccountTaxValidation(
                                reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                                status: AccountTaxValidationStatus.unverified
                            )
                        )
                    ],
                    taxRemittedBy: Nullable<AccountTaxRemittedBy>.value(AccountTaxRemittedBy.whop),
                    taxType: Nullable<AccountTaxType>.value(AccountTaxType.inclusive),
                    termsOfService: Nullable<File>.value(File(
                        blurhash: Nullable<String>.value("blurhash"),
                        contentType: Nullable<String>.value("content_type"),
                        createdAt: "created_at",
                        durationSeconds: Nullable<Double>.value(1.1),
                        filename: Nullable<String>.value("filename"),
                        height: Nullable<Int>.value(1),
                        id: "id",
                        multipartChunkSize: Optional(Nullable<Int>.value(1)),
                        multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                        multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            ),
                            FileMultipartUrl(
                                partNumber: 1,
                                url: "url"
                            )
                        ])),
                        object: "object",
                        optimizedUrl: Nullable<String>.value("optimized_url"),
                        removedByModeration: true,
                        size: Nullable<Int>.value(1),
                        uploadHeaders: Optional([
                            "upload_headers": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        uploadStatus: FileUploadStatus.pending,
                        uploadUrl: Optional(Nullable<String>.value("upload_url")),
                        url: Nullable<String>.value("url"),
                        visibility: FileVisibility.public,
                        waveformUrl: Nullable<String>.value("waveform_url"),
                        width: Nullable<Int>.value(1)
                    )),
                    threeDsLevel: Nullable<AccountThreeDsLevel>.value(AccountThreeDsLevel.mandateChallenge),
                    title: "title",
                    totalEarnedUsd: Nullable<Double>.value(1.1),
                    totalUsd: Nullable<String>.value("total_usd"),
                    trading: Nullable<TradingAccount>.value(TradingAccount(
                        accountId: Nullable<String>.value("account_id"),
                        hyperliquid: Nullable<TradingHyperliquidAccount>.value(TradingHyperliquidAccount(
                            address: "address",
                            depositable: Nullable<String>.value("depositable"),
                            marginSummary: Nullable<TradingMarginSummary>.value(TradingMarginSummary(
                                accountValue: Money(
                                    amount: "amount",
                                    currency: "currency",
                                    decimals: 1,
                                    displayDecimals: 1
                                ),
                                totalMarginUsed: Money(
                                    amount: "amount",
                                    currency: "currency",
                                    decimals: 1,
                                    displayDecimals: 1
                                ),
                                totalPositionNotional: Money(
                                    amount: "amount",
                                    currency: "currency",
                                    decimals: 1,
                                    displayDecimals: 1
                                ),
                                withdrawable: Money(
                                    amount: "amount",
                                    currency: "currency",
                                    decimals: 1,
                                    displayDecimals: 1
                                )
                            )),
                            positions: Nullable<[TradingPosition]>.value([]),
                            websocketSubscriptions: [
                                TradingWebsocketSubscription(
                                    channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                                    message: "message"
                                ),
                                TradingWebsocketSubscription(
                                    channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                                    message: "message"
                                )
                            ],
                            websocketUrl: "websocket_url"
                        )),
                        id: "id",
                        object: TradingAccountObject.tradingAccount,
                        provider: TradingAccountProvider.hyperliquid,
                        spot: Nullable<TradingSpotAccount>.value(TradingSpotAccount(
                            holdings: [
                                TradingSpotHolding(
                                    averageEntryPrice: .null,
                                    costBasis: Money(
                                        amount: "amount",
                                        currency: "currency",
                                        decimals: 1,
                                        displayDecimals: 1
                                    ),
                                    market: "market",
                                    realizedPnl: Money(
                                        amount: "amount",
                                        currency: "currency",
                                        decimals: 1,
                                        displayDecimals: 1
                                    ),
                                    unrealizedPnl: Money(
                                        amount: "amount",
                                        currency: "currency",
                                        decimals: 1,
                                        displayDecimals: 1
                                    ),
                                    unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                                ),
                                TradingSpotHolding(
                                    averageEntryPrice: .null,
                                    costBasis: Money(
                                        amount: "amount",
                                        currency: "currency",
                                        decimals: 1,
                                        displayDecimals: 1
                                    ),
                                    market: "market",
                                    realizedPnl: Money(
                                        amount: "amount",
                                        currency: "currency",
                                        decimals: 1,
                                        displayDecimals: 1
                                    ),
                                    unrealizedPnl: Money(
                                        amount: "amount",
                                        currency: "currency",
                                        decimals: 1,
                                        displayDecimals: 1
                                    ),
                                    unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                                )
                            ]
                        )),
                        userId: Nullable<String>.value("user_id")
                    )),
                    useLogoAsOpengraphImageFallback: true,
                    verification: [
                        "verification": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    volumeL30DUsd: Nullable<Double>.value(1.1),
                    volumeUsd: Nullable<Double>.value(1.1),
                    wallet: Nullable<AccountWallet>.value(AccountWallet(
                        address: "address",
                        id: "id",
                        network: AccountWalletNetwork.solana
                    )),
                    website: Nullable<String>.value("website"),
                    whopPartnerEnabledAt: Optional(Nullable<String>.value("whop_partner_enabled_at"))
                )
            ],
            pageInfo: ListAccountsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.accounts.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_spend_usd": 0,
                  "average_review_rating": 0,
                  "balances": [
                    {
                      "balance": "1500.0",
                      "breakdown": {
                        "available": "1500.0",
                        "finishing_settlement": "0",
                        "in_transit": "0",
                        "pending": "0",
                        "pending_settlements": [
                          {
                            "amount": "0.0",
                            "date": "2026-01-01"
                          }
                        ],
                        "perps": "0",
                        "reserve": "0"
                      },
                      "icon_url": "https://assets.whop.com/tokens/usdt.png",
                      "name": "Tether USD",
                      "price_usd": 1,
                      "symbol": "USDT",
                      "value_usd": "1500.00"
                    }
                  ],
                  "banner_image_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "business_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "4180 Burnet Rd",
                    "line2": "Suite 2",
                    "postal_code": "78756",
                    "state": "TX"
                  },
                  "business_name": "Shine Time Auto Detailing, LLC",
                  "business_type": "services",
                  "can_transfer_pending_balance_to_children": false,
                  "cancellation_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "capabilities": {
                    "accept_bank_payments": "active",
                    "accept_bnpl_payments": "active",
                    "accept_card_payments": "active",
                    "accept_card_present_payments": "active",
                    "bank_deposit": "active",
                    "card_deposit": "active",
                    "card_issuing": "active",
                    "crypto_deposit": "active",
                    "crypto_payout": "active",
                    "instant_payout": "active",
                    "run_ads": "active",
                    "standard_payout": "active",
                    "transfer": "active"
                  },
                  "card_present_readiness": [
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "AT"
                      ]
                    }
                  ],
                  "cards": {
                    "decline_reason": "compromised_identity",
                    "kind": "individual",
                    "status": "approved"
                  },
                  "collect_vat_id": false,
                  "company_formation": {
                    "documents": [
                      {
                        "id": "file_xxxxxxxxxxxxxx",
                        "name": "Articles of Organization",
                        "type": "articles_of_organization",
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/audio/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                      }
                    ],
                    "ein_registered": false,
                    "legal_name": "Shine Time Auto Detailing, LLC",
                    "signatures": {
                      "form8821": {
                        "expires_at": "2026-01-01T12:00:00.000Z",
                        "status": "pending",
                        "url": "https://sign.doola.com/shine-time-auto-detailing/form8821"
                      },
                      "ss4": {
                        "expires_at": "2026-01-01T12:00:00.000Z",
                        "status": "pending",
                        "url": "https://sign.doola.com/shine-time-auto-detailing/form8821"
                      }
                    },
                    "state_registered": true,
                    "status": "draft"
                  },
                  "country": "us",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customers_l30d": 1,
                  "deleted_at": "2026-01-01T12:00:00.000Z",
                  "description": "Mobile ceramic coating, paint correction, and interior detailing across the Austin metro.",
                  "dispute_fighter_enabled": false,
                  "dispute_rate": 0,
                  "economic_intelligence": false,
                  "email": "marcus@shinetime.example",
                  "eula": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "external_id": "connected_account_123",
                  "financing": {
                    "application_id": "inrq_xxxxxxxxxxxxxx",
                    "status": "requires_collection"
                  },
                  "funds_release_at": "funds_release_at",
                  "home_preferences": [
                    "hide_member_count"
                  ],
                  "id": "biz_xxxxxxxxxxxxxx",
                  "industry_type": "car_detailing",
                  "invoice_prefix": "INV",
                  "level": {
                    "account_level": 0,
                    "current": 0,
                    "points": 0,
                    "points_by_source": {
                      "actions": 0,
                      "ads": 0,
                      "cards": 0,
                      "partners": 0,
                      "trading": 0
                    },
                    "resets_at": "2026-01-01T12:00:00.000Z"
                  },
                  "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "merchant_of_record": "whop",
                  "metadata": {
                    "external_id": "connected_account_123"
                  },
                  "negative_balance_liability": "whop",
                  "onboarding_type": "platform",
                  "opengraph_image_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "opengraph_image_variant": "white",
                  "orchestration_enabled": true,
                  "other_business_description": "other_business_description",
                  "other_industry_description": "other_industry_description",
                  "owner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "parent_account": {
                    "fees": {
                      "crypto_swap_markup": {
                        "fixed_fee_usd": 0,
                        "percentage_fee": 3
                      },
                      "transfer_markup": {
                        "fixed_fee_usd": 0,
                        "percentage_fee": 0
                      }
                    },
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-holdings",
                    "title": "Shine Time Holdings"
                  },
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "email": "email",
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "referring_account": {
                      "id": "biz_xxxxxxxxxxxxxx",
                      "title": "Shine Time Auto Detailing"
                    },
                    "username": "username",
                    "whop_partner_verified_at": "whop_partner_verified_at"
                  },
                  "payment_controls": {
                    "checkout_limit": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "dispute_alert_auto_refund": {
                      "locked": false,
                      "threshold_usd": 500
                    },
                    "dispute_alert_fee_usd": 29,
                    "dispute_insurance": {
                      "enrolled": true,
                      "status": "calibrating"
                    },
                    "enforce_3ds": false,
                    "financing_disabled": false,
                    "high_risk_processing_fee_percentage": 0,
                    "payment_method_warnings": [
                      {
                        "key": "value"
                      }
                    ],
                    "pending_auto_topup_fee_percentage": 2,
                    "pending_balance_delay_days": 0,
                    "reserve": {
                      "amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "hold_period_days": 14,
                      "percentage": 15,
                      "set_by": "whop"
                    },
                    "resolution_center_auto_refund": {
                      "card_threshold_usd": 49.99,
                      "financing_threshold_usd": 25,
                      "locked": false,
                      "message": "We refunded your payment. Sorry it didn't work out.",
                      "paypal_threshold_usd": 40
                    },
                    "restricted_payment_methods": [
                      "card_visa"
                    ],
                    "undated_pending_reason": "kyc_incomplete",
                    "withdrawal_schedule": {
                      "day": 1,
                      "frequency": "manual",
                      "next_payout_date": "next_payout_date"
                    }
                  },
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "platform_credits": [
                    {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  ],
                  "privacy_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "product_tax_code": {
                    "id": "ptc_xxxxxxxxxxxxxx",
                    "name": "Services",
                    "product_type": "services"
                  },
                  "published_reviews_count": 0,
                  "recommended_actions": [
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    }
                  ],
                  "reports": {
                    "direct_count": 0,
                    "total_count": 0
                  },
                  "require_2fa": false,
                  "required_actions": [
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "standard_payout"
                      ],
                      "cta": "https://whop.com/dashboard/biz_xxxxxxxxxxxxxx/balance/",
                      "cta_label": "Verify now",
                      "description": "Complete verification to withdraw your earnings.",
                      "icon_url": "https://whop.com/illustrations/orange/shield.svg",
                      "status": "required",
                      "title": "Complete your identity verification"
                    }
                  ],
                  "return_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "rewards": [
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "qualification_progress": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "status": "in_progress"
                    }
                  ],
                  "route": "jordan",
                  "send_customer_emails": false,
                  "shipping_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "show_joined_whops": true,
                  "show_reviews_dtc": true,
                  "show_user_directory": true,
                  "social_links": [
                    {
                      "id": "social_1",
                      "title": "@shinetimedetail",
                      "url": "https://instagram.com/shinetimedetail",
                      "website": "x"
                    }
                  ],
                  "statement_descriptor": "BUSINESS",
                  "status": "active",
                  "status_reason": "Suspended - Fraudulent activity",
                  "store_page_config": {
                    "accent_color": "ruby",
                    "layout": "featured",
                    "profile_variant": "personal",
                    "whop_affiliate_link": true
                  },
                  "target_audience": "Owners of new and enthusiast vehicles in Austin, TX",
                  "tax_collection_enabled_states": [
                    "AL"
                  ],
                  "tax_identifiers": [
                    {
                      "id": "txid_xxxxxxxxxxxxxx",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "DE123456789",
                      "validation": {
                        "reason": null,
                        "status": "unverified"
                      }
                    }
                  ],
                  "tax_remitted_by": "whop",
                  "tax_type": "inclusive",
                  "terms_of_service": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "three_ds_level": "mandate_challenge",
                  "title": "Shine Time Auto Detailing",
                  "total_earned_usd": 0,
                  "total_usd": "50.00",
                  "trading": {
                    "account_id": "account_id",
                    "hyperliquid": {
                      "address": "address",
                      "depositable": "depositable",
                      "margin_summary": {
                        "account_value": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "total_margin_used": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "total_position_notional": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "withdrawable": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        }
                      },
                      "positions": [
                        {
                          "entry_price": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "hyperliquid": {
                            "cumulative_funding": {
                              "all_time": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "since_change": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "since_open": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              }
                            },
                            "leverage": {
                              "type": "cross",
                              "value": 1
                            },
                            "liquidation_price": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "margin_used": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "return_on_equity": "return_on_equity"
                          },
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          }
                        }
                      ],
                      "websocket_subscriptions": [
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        }
                      ],
                      "websocket_url": "websocket_url"
                    },
                    "id": "id",
                    "object": "trading_account",
                    "provider": "hyperliquid",
                    "spot": {
                      "holdings": [
                        {
                          "average_entry_price": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "cost_basis": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "unrealized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "unrealized_pnl_percentage": null
                        }
                      ]
                    },
                    "user_id": "user_id"
                  },
                  "use_logo_as_opengraph_image_fallback": false,
                  "verification": {
                    "business": null,
                    "individual": null
                  },
                  "volume_l30d_usd": 0,
                  "volume_usd": 1.1,
                  "wallet": {
                    "address": "0xabc123",
                    "id": "cwal_xxxxxxxxxxxxxx",
                    "network": "solana"
                  },
                  "website": "https://shinetimedetail.com",
                  "whop_partner_enabled_at": "whop_partner_enabled_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Account(
            adsSpendUsd: Nullable<Double>.value(0),
            averageReviewRating: 0,
            balances: [
                AccountBalanceToken(
                    balance: "1500.0",
                    breakdown: AccountBalanceBreakdown(
                        available: "1500.0",
                        finishingSettlement: "0",
                        inTransit: "0",
                        pending: "0",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "0.0",
                                date: "2026-01-01"
                            )
                        ],
                        perps: "0",
                        reserve: "0"
                    ),
                    iconUrl: Nullable<String>.value("https://assets.whop.com/tokens/usdt.png"),
                    name: "Tether USD",
                    priceUsd: Nullable<Double>.value(1),
                    symbol: "USDT",
                    valueUsd: Nullable<String>.value("1500.00")
                )
            ],
            bannerImageUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            businessAddress: Nullable<[String: JSONValue]>.value([
                "city": JSONValue.string("Austin"), 
                "country": JSONValue.string("US"), 
                "line1": JSONValue.string("4180 Burnet Rd"), 
                "line2": JSONValue.string("Suite 2"), 
                "postal_code": JSONValue.string("78756"), 
                "state": JSONValue.string("TX")
            ]),
            businessName: Nullable<String>.value("Shine Time Auto Detailing, LLC"),
            businessType: Nullable<String>.value("services"),
            canTransferPendingBalanceToChildren: false,
            cancellationPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            capabilities: Nullable<AccountCapabilities>.value(AccountCapabilities(
                acceptBankPayments: AccountCapabilitiesAcceptBankPayments.active,
                acceptBnplPayments: AccountCapabilitiesAcceptBnplPayments.active,
                acceptCardPayments: AccountCapabilitiesAcceptCardPayments.active,
                acceptCardPresentPayments: AccountCapabilitiesAcceptCardPresentPayments.active,
                bankDeposit: AccountCapabilitiesBankDeposit.active,
                cardDeposit: AccountCapabilitiesCardDeposit.active,
                cardIssuing: AccountCapabilitiesCardIssuing.active,
                cryptoDeposit: AccountCapabilitiesCryptoDeposit.active,
                cryptoPayout: AccountCapabilitiesCryptoPayout.active,
                instantPayout: AccountCapabilitiesInstantPayout.active,
                runAds: AccountCapabilitiesRunAds.active,
                standardPayout: AccountCapabilitiesStandardPayout.active,
                transfer: AccountCapabilitiesTransfer.active
            )),
            cardPresentReadiness: Nullable<[AccountCardPresentReadiness]>.value([
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "AT"
                    ]
                )
            ]),
            cards: Nullable<AccountCards>.value(AccountCards(
                declineReason: Nullable<AccountCardsDeclineReason>.value(AccountCardsDeclineReason.compromisedIdentity),
                kind: Nullable<AccountCardsKind>.value(AccountCardsKind.individual),
                status: AccountCardsStatus.approved
            )),
            collectVatId: false,
            companyFormation: AccountCompanyFormation(
                documents: Optional([
                    AccountCompanyFormationDocument(
                        id: "file_xxxxxxxxxxxxxx",
                        name: "Articles of Organization",
                        type: "articles_of_organization",
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/audio/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                    )
                ]),
                einRegistered: Optional(false),
                legalName: Optional(Nullable<String>.value("Shine Time Auto Detailing, LLC")),
                signatures: Optional(AccountCompanyFormationSignatures(
                    form8821: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("2026-01-01T12:00:00.000Z"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("https://sign.doola.com/shine-time-auto-detailing/form8821")
                    )),
                    ss4: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("2026-01-01T12:00:00.000Z"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("https://sign.doola.com/shine-time-auto-detailing/form8821")
                    ))
                )),
                stateRegistered: Optional(true),
                status: Optional(AccountCompanyFormationStatus.draft)
            ),
            country: Nullable<String>.value("us"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customersL30D: Nullable<Int>.value(1),
            deletedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            description: Nullable<String>.value("Mobile ceramic coating, paint correction, and interior detailing across the Austin metro."),
            disputeFighterEnabled: false,
            disputeRate: Nullable<Double>.value(0),
            economicIntelligence: false,
            email: Nullable<String>.value("marcus@shinetime.example"),
            eula: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            externalId: Nullable<String>.value("connected_account_123"),
            financing: Nullable<AccountFinancing>.value(AccountFinancing(
                applicationId: "inrq_xxxxxxxxxxxxxx",
                status: AccountFinancingStatus.requiresCollection
            )),
            fundsReleaseAt: Nullable<String>.value("funds_release_at"),
            homePreferences: [
                AccountHomePreferencesItem.hideMemberCount
            ],
            id: "biz_xxxxxxxxxxxxxx",
            industryType: Nullable<String>.value("car_detailing"),
            invoicePrefix: Nullable<String>.value("INV"),
            level: Nullable<AccountLevel>.value(AccountLevel(
                accountLevel: 0,
                current: 0,
                points: 0,
                pointsBySource: OwnerLevelPoints(
                    actions: 0,
                    ads: 0,
                    cards: 0,
                    partners: 0,
                    trading: 0
                ),
                resetsAt: "2026-01-01T12:00:00.000Z"
            )),
            logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            merchantOfRecord: Nullable<AccountMerchantOfRecord>.value(AccountMerchantOfRecord.whop),
            metadata: [
                "external_id": JSONValue.string("connected_account_123")
            ],
            negativeBalanceLiability: Nullable<AccountNegativeBalanceLiability>.value(AccountNegativeBalanceLiability.whop),
            onboardingType: Nullable<AccountOnboardingType>.value(AccountOnboardingType.platform),
            opengraphImageUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            opengraphImageVariant: Nullable<AccountOpengraphImageVariant>.value(AccountOpengraphImageVariant.white),
            orchestrationEnabled: true,
            otherBusinessDescription: Nullable<String>.value("other_business_description"),
            otherIndustryDescription: Nullable<String>.value("other_industry_description"),
            owner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            parentAccount: Nullable<AccountParent>.value(AccountParent(
                fees: Optional([
                    "crypto_swap_markup": AccountParentFeesValue(
                        fixedFeeUsd: 0,
                        percentageFee: 3
                    ), 
                    "transfer_markup": AccountParentFeesValue(
                        fixedFeeUsd: 0,
                        percentageFee: 0
                    )
                ]),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-holdings",
                title: "Shine Time Holdings"
            )),
            partner: Optional(Nullable<AccountPartner>.value(AccountPartner(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                email: Nullable<String>.value("email"),
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                    id: "biz_xxxxxxxxxxxxxx",
                    title: "Shine Time Auto Detailing"
                )),
                username: "username",
                whopPartnerVerifiedAt: Nullable<String>.value("whop_partner_verified_at")
            ))),
            paymentControls: Nullable<AccountPaymentControls>.value(AccountPaymentControls(
                checkoutLimit: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl(
                    locked: false,
                    thresholdUsd: Nullable<Double>.value(500)
                ),
                disputeAlertFeeUsd: Nullable<Double>.value(29),
                disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                    enrolled: true,
                    status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
                )),
                enforce3Ds: false,
                financingDisabled: false,
                highRiskProcessingFeePercentage: 0,
                paymentMethodWarnings: [
                    [
                        "key": JSONValue.string("value")
                    ]
                ],
                pendingAutoTopupFeePercentage: 2,
                pendingBalanceDelayDays: 0,
                reserve: AccountReserveControl(
                    amount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    holdPeriodDays: 14,
                    percentage: Nullable<Double>.value(15),
                    setBy: AccountReserveControlSetBy.whop
                ),
                resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl(
                    cardThresholdUsd: Nullable<Double>.value(49.99),
                    financingThresholdUsd: Nullable<Double>.value(25),
                    locked: false,
                    message: Nullable<String>.value("We refunded your payment. Sorry it didn't work out."),
                    paypalThresholdUsd: Nullable<Double>.value(40)
                ),
                restrictedPaymentMethods: [
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa
                ],
                undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>.value(AccountPaymentControlsUndatedPendingReason.kycIncomplete),
                withdrawalSchedule: AccountWithdrawalScheduleControl(
                    day: Nullable<Int>.value(1),
                    frequency: AccountWithdrawalScheduleControlFrequency.manual,
                    nextPayoutDate: Nullable<String>.value("next_payout_date")
                )
            )),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            platformCredits: [
                Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            ],
            privacyPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            productTaxCode: Nullable<[String: JSONValue]>.value([
                "id": JSONValue.string("ptc_xxxxxxxxxxxxxx"), 
                "name": JSONValue.string("Services"), 
                "product_type": JSONValue.string("services")
            ]),
            publishedReviewsCount: 0,
            recommendedActions: Nullable<[AccountRecommendedAction]>.value([
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                )
            ]),
            reports: Optional(TeamReports(
                directCount: 0,
                totalCount: 0
            )),
            require2Fa: false,
            requiredActions: Nullable<[AccountRequiredAction]>.value([
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "standard_payout"
                    ],
                    cta: Nullable<String>.value("https://whop.com/dashboard/biz_xxxxxxxxxxxxxx/balance/"),
                    ctaLabel: "Verify now",
                    description: "Complete verification to withdraw your earnings.",
                    iconUrl: Nullable<String>.value("https://whop.com/illustrations/orange/shield.svg"),
                    status: AccountRequiredActionStatus.required,
                    title: "Complete your identity verification"
                )
            ]),
            returnPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            rewards: Optional([
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    qualificationProgress: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                )
            ]),
            route: "jordan",
            sendCustomerEmails: false,
            shippingPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            showJoinedWhops: true,
            showReviewsDtc: true,
            showUserDirectory: true,
            socialLinks: [
                AccountSocialLink(
                    id: "social_1",
                    title: Nullable<String>.value("@shinetimedetail"),
                    url: "https://instagram.com/shinetimedetail",
                    website: AccountSocialLinkWebsite.x
                )
            ],
            statementDescriptor: Nullable<String>.value("BUSINESS"),
            status: Nullable<String>.value("active"),
            statusReason: Nullable<String>.value("Suspended - Fraudulent activity"),
            storePageConfig: AccountStorePageConfig(
                accentColor: Nullable<AccountStorePageConfigAccentColor>.value(AccountStorePageConfigAccentColor.ruby),
                layout: Nullable<AccountStorePageConfigLayout>.value(AccountStorePageConfigLayout.featured),
                profileVariant: Nullable<AccountStorePageConfigProfileVariant>.value(AccountStorePageConfigProfileVariant.personal),
                whopAffiliateLink: true
            ),
            targetAudience: Nullable<String>.value("Owners of new and enthusiast vehicles in Austin, TX"),
            taxCollectionEnabledStates: [
                "AL"
            ],
            taxIdentifiers: [
                AccountTaxIdentifier(
                    id: "txid_xxxxxxxxxxxxxx",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "DE123456789",
                    validation: AccountTaxValidation(
                        reason: .null,
                        status: AccountTaxValidationStatus.unverified
                    )
                )
            ],
            taxRemittedBy: Nullable<AccountTaxRemittedBy>.value(AccountTaxRemittedBy.whop),
            taxType: Nullable<AccountTaxType>.value(AccountTaxType.inclusive),
            termsOfService: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            threeDsLevel: Nullable<AccountThreeDsLevel>.value(AccountThreeDsLevel.mandateChallenge),
            title: "Shine Time Auto Detailing",
            totalEarnedUsd: Nullable<Double>.value(0),
            totalUsd: Nullable<String>.value("50.00"),
            trading: Nullable<TradingAccount>.value(TradingAccount(
                accountId: Nullable<String>.value("account_id"),
                hyperliquid: Nullable<TradingHyperliquidAccount>.value(TradingHyperliquidAccount(
                    address: "address",
                    depositable: Nullable<String>.value("depositable"),
                    marginSummary: Nullable<TradingMarginSummary>.value(TradingMarginSummary(
                        accountValue: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        totalMarginUsed: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        totalPositionNotional: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        withdrawable: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        )
                    )),
                    positions: Nullable<[TradingPosition]>.value([
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            hyperliquid: Nullable<TradingHyperliquidPosition>.value(TradingHyperliquidPosition(
                                cumulativeFunding: TradingCumulativeFunding(
                                    allTime: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    sinceChange: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    sinceOpen: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    ))
                                ),
                                leverage: TradingPositionLeverage(
                                    type: TradingPositionLeverageType.cross,
                                    value: 1
                                ),
                                liquidationPrice: Nullable<Money>.value(Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                )),
                                marginUsed: Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                ),
                                returnOnEquity: "return_on_equity"
                            )),
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )
                        )
                    ]),
                    websocketSubscriptions: [
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        )
                    ],
                    websocketUrl: "websocket_url"
                )),
                id: "id",
                object: TradingAccountObject.tradingAccount,
                provider: TradingAccountProvider.hyperliquid,
                spot: Nullable<TradingSpotAccount>.value(TradingSpotAccount(
                    holdings: [
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            costBasis: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            unrealizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            unrealizedPnlPercentage: .null
                        )
                    ]
                )),
                userId: Nullable<String>.value("user_id")
            )),
            useLogoAsOpengraphImageFallback: false,
            verification: [
                "business": JSONValue.value, 
                "individual": JSONValue.value
            ],
            volumeL30DUsd: Nullable<Double>.value(0),
            volumeUsd: Nullable<Double>.value(1.1),
            wallet: Nullable<AccountWallet>.value(AccountWallet(
                address: "0xabc123",
                id: "cwal_xxxxxxxxxxxxxx",
                network: AccountWalletNetwork.solana
            )),
            website: Nullable<String>.value("https://shinetimedetail.com"),
            whopPartnerEnabledAt: Optional(Nullable<String>.value("whop_partner_enabled_at"))
        )
        let response = try await client.accounts.create(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_spend_usd": 1.1,
                  "average_review_rating": 1.1,
                  "balances": [
                    {
                      "balance": "balance",
                      "breakdown": {
                        "available": "available",
                        "finishing_settlement": "finishing_settlement",
                        "in_transit": "in_transit",
                        "pending": "pending",
                        "pending_settlements": [
                          {
                            "amount": "amount",
                            "date": "date"
                          },
                          {
                            "amount": "amount",
                            "date": "date"
                          }
                        ],
                        "perps": "perps",
                        "reserve": "reserve"
                      },
                      "icon_url": "icon_url",
                      "name": "name",
                      "price_usd": 1.1,
                      "symbol": "symbol",
                      "value_usd": "value_usd"
                    },
                    {
                      "balance": "balance",
                      "breakdown": {
                        "available": "available",
                        "finishing_settlement": "finishing_settlement",
                        "in_transit": "in_transit",
                        "pending": "pending",
                        "pending_settlements": [
                          {
                            "amount": "amount",
                            "date": "date"
                          },
                          {
                            "amount": "amount",
                            "date": "date"
                          }
                        ],
                        "perps": "perps",
                        "reserve": "reserve"
                      },
                      "icon_url": "icon_url",
                      "name": "name",
                      "price_usd": 1.1,
                      "symbol": "symbol",
                      "value_usd": "value_usd"
                    }
                  ],
                  "banner_image_url": "banner_image_url",
                  "business_address": {
                    "business_address": {
                      "key": "value"
                    }
                  },
                  "business_name": "business_name",
                  "business_type": "business_type",
                  "can_transfer_pending_balance_to_children": true,
                  "cancellation_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "capabilities": {
                    "accept_bank_payments": "active",
                    "accept_bnpl_payments": "active",
                    "accept_card_payments": "active",
                    "accept_card_present_payments": "active",
                    "bank_deposit": "active",
                    "card_deposit": "active",
                    "card_issuing": "active",
                    "crypto_deposit": "active",
                    "crypto_payout": "active",
                    "instant_payout": "active",
                    "run_ads": "active",
                    "standard_payout": "active",
                    "transfer": "active"
                  },
                  "card_present_readiness": [
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "supported_countries",
                        "supported_countries"
                      ]
                    },
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "supported_countries",
                        "supported_countries"
                      ]
                    }
                  ],
                  "cards": {
                    "decline_reason": "compromised_identity",
                    "kind": "individual",
                    "status": "approved"
                  },
                  "collect_vat_id": true,
                  "company_formation": {
                    "documents": [
                      {
                        "id": "id",
                        "name": "name",
                        "type": "type",
                        "url": "url"
                      },
                      {
                        "id": "id",
                        "name": "name",
                        "type": "type",
                        "url": "url"
                      }
                    ],
                    "ein_registered": true,
                    "legal_name": "legal_name",
                    "signatures": {
                      "form8821": {
                        "expires_at": "expires_at",
                        "status": "pending",
                        "url": "url"
                      },
                      "ss4": {
                        "expires_at": "expires_at",
                        "status": "pending",
                        "url": "url"
                      }
                    },
                    "state_registered": true,
                    "status": "draft"
                  },
                  "country": "country",
                  "created_at": "created_at",
                  "customers_l30d": 1,
                  "deleted_at": "deleted_at",
                  "description": "description",
                  "dispute_fighter_enabled": true,
                  "dispute_rate": 1.1,
                  "economic_intelligence": true,
                  "email": "email",
                  "eula": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "external_id": "external_id",
                  "financing": {
                    "application_id": "application_id",
                    "status": "requires_collection"
                  },
                  "funds_release_at": "funds_release_at",
                  "home_preferences": [
                    "hide_member_count",
                    "hide_member_count"
                  ],
                  "id": "id",
                  "industry_type": "industry_type",
                  "invoice_prefix": "invoice_prefix",
                  "level": {
                    "account_level": 1,
                    "current": 1,
                    "points": 1,
                    "points_by_source": {
                      "actions": 1,
                      "ads": 1,
                      "cards": 1,
                      "partners": 1,
                      "trading": 1
                    },
                    "resets_at": "resets_at"
                  },
                  "logo_url": "logo_url",
                  "merchant_of_record": "whop",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "negative_balance_liability": "whop",
                  "onboarding_type": "platform",
                  "opengraph_image_url": "opengraph_image_url",
                  "opengraph_image_variant": "white",
                  "orchestration_enabled": true,
                  "other_business_description": "other_business_description",
                  "other_industry_description": "other_industry_description",
                  "owner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "parent_account": {
                    "fees": {
                      "fees": {
                        "fixed_fee_usd": 1.1,
                        "percentage_fee": 1.1
                      }
                    },
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "email": "email",
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "referring_account": {
                      "id": "id",
                      "title": "title"
                    },
                    "username": "username",
                    "whop_partner_verified_at": "whop_partner_verified_at"
                  },
                  "payment_controls": {
                    "checkout_limit": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "dispute_alert_auto_refund": {
                      "locked": true,
                      "threshold_usd": 1.1
                    },
                    "dispute_alert_fee_usd": 1.1,
                    "dispute_insurance": {
                      "enrolled": true,
                      "status": "calibrating"
                    },
                    "enforce_3ds": true,
                    "financing_disabled": true,
                    "high_risk_processing_fee_percentage": 1.1,
                    "payment_method_warnings": [
                      {
                        "payment_method_warnings": {
                          "key": "value"
                        }
                      },
                      {
                        "payment_method_warnings": {
                          "key": "value"
                        }
                      }
                    ],
                    "pending_auto_topup_fee_percentage": 1.1,
                    "pending_balance_delay_days": 1,
                    "reserve": {
                      "amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "hold_period_days": 1,
                      "percentage": 1.1,
                      "set_by": "whop"
                    },
                    "resolution_center_auto_refund": {
                      "card_threshold_usd": 1.1,
                      "financing_threshold_usd": 1.1,
                      "locked": true,
                      "message": "message",
                      "paypal_threshold_usd": 1.1
                    },
                    "restricted_payment_methods": [
                      "card_visa",
                      "card_visa"
                    ],
                    "undated_pending_reason": "kyc_incomplete",
                    "withdrawal_schedule": {
                      "day": 1,
                      "frequency": "manual",
                      "next_payout_date": "next_payout_date"
                    }
                  },
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "platform_credits": [
                    {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  ],
                  "privacy_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "product_tax_code": {
                    "product_tax_code": {
                      "key": "value"
                    }
                  },
                  "published_reviews_count": 1,
                  "recommended_actions": [
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    },
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    }
                  ],
                  "reports": {
                    "direct_count": 1,
                    "total_count": 1
                  },
                  "require_2fa": true,
                  "required_actions": [
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "status": "required",
                      "title": "title"
                    },
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "status": "required",
                      "title": "title"
                    }
                  ],
                  "return_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "rewards": [
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_progress": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "status": "in_progress"
                    },
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_progress": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "status": "in_progress"
                    }
                  ],
                  "route": "route",
                  "send_customer_emails": true,
                  "shipping_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "show_joined_whops": true,
                  "show_reviews_dtc": true,
                  "show_user_directory": true,
                  "social_links": [
                    {
                      "id": "id",
                      "title": "title",
                      "url": "url",
                      "website": "x"
                    },
                    {
                      "id": "id",
                      "title": "title",
                      "url": "url",
                      "website": "x"
                    }
                  ],
                  "statement_descriptor": "statement_descriptor",
                  "status": "status",
                  "status_reason": "status_reason",
                  "store_page_config": {
                    "accent_color": "ruby",
                    "layout": "featured",
                    "profile_variant": "personal",
                    "whop_affiliate_link": true
                  },
                  "target_audience": "target_audience",
                  "tax_collection_enabled_states": [
                    "tax_collection_enabled_states",
                    "tax_collection_enabled_states"
                  ],
                  "tax_identifiers": [
                    {
                      "id": "id",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "tax_id_value",
                      "validation": {
                        "reason": "invalid_format",
                        "status": "unverified"
                      }
                    },
                    {
                      "id": "id",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "tax_id_value",
                      "validation": {
                        "reason": "invalid_format",
                        "status": "unverified"
                      }
                    }
                  ],
                  "tax_remitted_by": "whop",
                  "tax_type": "inclusive",
                  "terms_of_service": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "three_ds_level": "mandate_challenge",
                  "title": "title",
                  "total_earned_usd": 1.1,
                  "total_usd": "total_usd",
                  "trading": {
                    "account_id": "account_id",
                    "hyperliquid": {
                      "address": "address",
                      "depositable": "depositable",
                      "margin_summary": {
                        "account_value": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "total_margin_used": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "total_position_notional": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "withdrawable": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        }
                      },
                      "positions": [
                        {
                          "entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "hyperliquid": null,
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        },
                        {
                          "entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "hyperliquid": null,
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        }
                      ],
                      "websocket_subscriptions": [
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        },
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        }
                      ],
                      "websocket_url": "websocket_url"
                    },
                    "id": "id",
                    "object": "trading_account",
                    "provider": "hyperliquid",
                    "spot": {
                      "holdings": [
                        {
                          "average_entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "cost_basis": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl_percentage": 1.1
                        },
                        {
                          "average_entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "cost_basis": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl_percentage": 1.1
                        }
                      ]
                    },
                    "user_id": "user_id"
                  },
                  "use_logo_as_opengraph_image_fallback": true,
                  "verification": {
                    "verification": {
                      "key": "value"
                    }
                  },
                  "volume_l30d_usd": 1.1,
                  "volume_usd": 1.1,
                  "wallet": {
                    "address": "address",
                    "id": "id",
                    "network": "solana"
                  },
                  "website": "website",
                  "whop_partner_enabled_at": "whop_partner_enabled_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Account(
            adsSpendUsd: Nullable<Double>.value(1.1),
            averageReviewRating: 1.1,
            balances: [
                AccountBalanceToken(
                    balance: "balance",
                    breakdown: AccountBalanceBreakdown(
                        available: "available",
                        finishingSettlement: "finishing_settlement",
                        inTransit: "in_transit",
                        pending: "pending",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            ),
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            )
                        ],
                        perps: "perps",
                        reserve: "reserve"
                    ),
                    iconUrl: Nullable<String>.value("icon_url"),
                    name: "name",
                    priceUsd: Nullable<Double>.value(1.1),
                    symbol: "symbol",
                    valueUsd: Nullable<String>.value("value_usd")
                ),
                AccountBalanceToken(
                    balance: "balance",
                    breakdown: AccountBalanceBreakdown(
                        available: "available",
                        finishingSettlement: "finishing_settlement",
                        inTransit: "in_transit",
                        pending: "pending",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            ),
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            )
                        ],
                        perps: "perps",
                        reserve: "reserve"
                    ),
                    iconUrl: Nullable<String>.value("icon_url"),
                    name: "name",
                    priceUsd: Nullable<Double>.value(1.1),
                    symbol: "symbol",
                    valueUsd: Nullable<String>.value("value_usd")
                )
            ],
            bannerImageUrl: Nullable<String>.value("banner_image_url"),
            businessAddress: Nullable<[String: JSONValue]>.value([
                "business_address": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            businessName: Nullable<String>.value("business_name"),
            businessType: Nullable<String>.value("business_type"),
            canTransferPendingBalanceToChildren: true,
            cancellationPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            capabilities: Nullable<AccountCapabilities>.value(AccountCapabilities(
                acceptBankPayments: AccountCapabilitiesAcceptBankPayments.active,
                acceptBnplPayments: AccountCapabilitiesAcceptBnplPayments.active,
                acceptCardPayments: AccountCapabilitiesAcceptCardPayments.active,
                acceptCardPresentPayments: AccountCapabilitiesAcceptCardPresentPayments.active,
                bankDeposit: AccountCapabilitiesBankDeposit.active,
                cardDeposit: AccountCapabilitiesCardDeposit.active,
                cardIssuing: AccountCapabilitiesCardIssuing.active,
                cryptoDeposit: AccountCapabilitiesCryptoDeposit.active,
                cryptoPayout: AccountCapabilitiesCryptoPayout.active,
                instantPayout: AccountCapabilitiesInstantPayout.active,
                runAds: AccountCapabilitiesRunAds.active,
                standardPayout: AccountCapabilitiesStandardPayout.active,
                transfer: AccountCapabilitiesTransfer.active
            )),
            cardPresentReadiness: Nullable<[AccountCardPresentReadiness]>.value([
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "supported_countries",
                        "supported_countries"
                    ]
                ),
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "supported_countries",
                        "supported_countries"
                    ]
                )
            ]),
            cards: Nullable<AccountCards>.value(AccountCards(
                declineReason: Nullable<AccountCardsDeclineReason>.value(AccountCardsDeclineReason.compromisedIdentity),
                kind: Nullable<AccountCardsKind>.value(AccountCardsKind.individual),
                status: AccountCardsStatus.approved
            )),
            collectVatId: true,
            companyFormation: AccountCompanyFormation(
                documents: Optional([
                    AccountCompanyFormationDocument(
                        id: "id",
                        name: "name",
                        type: "type",
                        url: "url"
                    ),
                    AccountCompanyFormationDocument(
                        id: "id",
                        name: "name",
                        type: "type",
                        url: "url"
                    )
                ]),
                einRegistered: Optional(true),
                legalName: Optional(Nullable<String>.value("legal_name")),
                signatures: Optional(AccountCompanyFormationSignatures(
                    form8821: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("expires_at"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("url")
                    )),
                    ss4: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("expires_at"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("url")
                    ))
                )),
                stateRegistered: Optional(true),
                status: Optional(AccountCompanyFormationStatus.draft)
            ),
            country: Nullable<String>.value("country"),
            createdAt: "created_at",
            customersL30D: Nullable<Int>.value(1),
            deletedAt: Nullable<String>.value("deleted_at"),
            description: Nullable<String>.value("description"),
            disputeFighterEnabled: true,
            disputeRate: Nullable<Double>.value(1.1),
            economicIntelligence: true,
            email: Nullable<String>.value("email"),
            eula: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            externalId: Nullable<String>.value("external_id"),
            financing: Nullable<AccountFinancing>.value(AccountFinancing(
                applicationId: "application_id",
                status: AccountFinancingStatus.requiresCollection
            )),
            fundsReleaseAt: Nullable<String>.value("funds_release_at"),
            homePreferences: [
                AccountHomePreferencesItem.hideMemberCount,
                AccountHomePreferencesItem.hideMemberCount
            ],
            id: "id",
            industryType: Nullable<String>.value("industry_type"),
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            level: Nullable<AccountLevel>.value(AccountLevel(
                accountLevel: 1,
                current: 1,
                points: 1,
                pointsBySource: OwnerLevelPoints(
                    actions: 1,
                    ads: 1,
                    cards: 1,
                    partners: 1,
                    trading: 1
                ),
                resetsAt: "resets_at"
            )),
            logoUrl: Nullable<String>.value("logo_url"),
            merchantOfRecord: Nullable<AccountMerchantOfRecord>.value(AccountMerchantOfRecord.whop),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            negativeBalanceLiability: Nullable<AccountNegativeBalanceLiability>.value(AccountNegativeBalanceLiability.whop),
            onboardingType: Nullable<AccountOnboardingType>.value(AccountOnboardingType.platform),
            opengraphImageUrl: Nullable<String>.value("opengraph_image_url"),
            opengraphImageVariant: Nullable<AccountOpengraphImageVariant>.value(AccountOpengraphImageVariant.white),
            orchestrationEnabled: true,
            otherBusinessDescription: Nullable<String>.value("other_business_description"),
            otherIndustryDescription: Nullable<String>.value("other_industry_description"),
            owner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            parentAccount: Nullable<AccountParent>.value(AccountParent(
                fees: Optional([
                    "fees": AccountParentFeesValue(
                        fixedFeeUsd: 1.1,
                        percentageFee: 1.1
                    )
                ]),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            partner: Optional(Nullable<AccountPartner>.value(AccountPartner(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                email: Nullable<String>.value("email"),
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                    id: "id",
                    title: "title"
                )),
                username: "username",
                whopPartnerVerifiedAt: Nullable<String>.value("whop_partner_verified_at")
            ))),
            paymentControls: Nullable<AccountPaymentControls>.value(AccountPaymentControls(
                checkoutLimit: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl(
                    locked: true,
                    thresholdUsd: Nullable<Double>.value(1.1)
                ),
                disputeAlertFeeUsd: Nullable<Double>.value(1.1),
                disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                    enrolled: true,
                    status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
                )),
                enforce3Ds: true,
                financingDisabled: true,
                highRiskProcessingFeePercentage: 1.1,
                paymentMethodWarnings: [
                    [
                        "payment_method_warnings": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    [
                        "payment_method_warnings": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                ],
                pendingAutoTopupFeePercentage: 1.1,
                pendingBalanceDelayDays: 1,
                reserve: AccountReserveControl(
                    amount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    holdPeriodDays: 1,
                    percentage: Nullable<Double>.value(1.1),
                    setBy: AccountReserveControlSetBy.whop
                ),
                resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl(
                    cardThresholdUsd: Nullable<Double>.value(1.1),
                    financingThresholdUsd: Nullable<Double>.value(1.1),
                    locked: true,
                    message: Nullable<String>.value("message"),
                    paypalThresholdUsd: Nullable<Double>.value(1.1)
                ),
                restrictedPaymentMethods: [
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa,
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa
                ],
                undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>.value(AccountPaymentControlsUndatedPendingReason.kycIncomplete),
                withdrawalSchedule: AccountWithdrawalScheduleControl(
                    day: Nullable<Int>.value(1),
                    frequency: AccountWithdrawalScheduleControlFrequency.manual,
                    nextPayoutDate: Nullable<String>.value("next_payout_date")
                )
            )),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            platformCredits: [
                Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            ],
            privacyPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            productTaxCode: Nullable<[String: JSONValue]>.value([
                "product_tax_code": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            publishedReviewsCount: 1,
            recommendedActions: Nullable<[AccountRecommendedAction]>.value([
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                ),
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                )
            ]),
            reports: Optional(TeamReports(
                directCount: 1,
                totalCount: 1
            )),
            require2Fa: true,
            requiredActions: Nullable<[AccountRequiredAction]>.value([
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: Nullable<String>.value("cta"),
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    status: AccountRequiredActionStatus.required,
                    title: "title"
                ),
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: Nullable<String>.value("cta"),
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    status: AccountRequiredActionStatus.required,
                    title: "title"
                )
            ]),
            returnPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            rewards: Optional([
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationProgress: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                ),
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationProgress: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                )
            ]),
            route: "route",
            sendCustomerEmails: true,
            shippingPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            showJoinedWhops: true,
            showReviewsDtc: true,
            showUserDirectory: true,
            socialLinks: [
                AccountSocialLink(
                    id: "id",
                    title: Nullable<String>.value("title"),
                    url: "url",
                    website: AccountSocialLinkWebsite.x
                ),
                AccountSocialLink(
                    id: "id",
                    title: Nullable<String>.value("title"),
                    url: "url",
                    website: AccountSocialLinkWebsite.x
                )
            ],
            statementDescriptor: Nullable<String>.value("statement_descriptor"),
            status: Nullable<String>.value("status"),
            statusReason: Nullable<String>.value("status_reason"),
            storePageConfig: AccountStorePageConfig(
                accentColor: Nullable<AccountStorePageConfigAccentColor>.value(AccountStorePageConfigAccentColor.ruby),
                layout: Nullable<AccountStorePageConfigLayout>.value(AccountStorePageConfigLayout.featured),
                profileVariant: Nullable<AccountStorePageConfigProfileVariant>.value(AccountStorePageConfigProfileVariant.personal),
                whopAffiliateLink: true
            ),
            targetAudience: Nullable<String>.value("target_audience"),
            taxCollectionEnabledStates: [
                "tax_collection_enabled_states",
                "tax_collection_enabled_states"
            ],
            taxIdentifiers: [
                AccountTaxIdentifier(
                    id: "id",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "tax_id_value",
                    validation: AccountTaxValidation(
                        reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                        status: AccountTaxValidationStatus.unverified
                    )
                ),
                AccountTaxIdentifier(
                    id: "id",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "tax_id_value",
                    validation: AccountTaxValidation(
                        reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                        status: AccountTaxValidationStatus.unverified
                    )
                )
            ],
            taxRemittedBy: Nullable<AccountTaxRemittedBy>.value(AccountTaxRemittedBy.whop),
            taxType: Nullable<AccountTaxType>.value(AccountTaxType.inclusive),
            termsOfService: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            threeDsLevel: Nullable<AccountThreeDsLevel>.value(AccountThreeDsLevel.mandateChallenge),
            title: "title",
            totalEarnedUsd: Nullable<Double>.value(1.1),
            totalUsd: Nullable<String>.value("total_usd"),
            trading: Nullable<TradingAccount>.value(TradingAccount(
                accountId: Nullable<String>.value("account_id"),
                hyperliquid: Nullable<TradingHyperliquidAccount>.value(TradingHyperliquidAccount(
                    address: "address",
                    depositable: Nullable<String>.value("depositable"),
                    marginSummary: Nullable<TradingMarginSummary>.value(TradingMarginSummary(
                        accountValue: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        totalMarginUsed: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        totalPositionNotional: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        withdrawable: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )
                    )),
                    positions: Nullable<[TradingPosition]>.value([
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            hyperliquid: .null,
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        ),
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            hyperliquid: .null,
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        )
                    ]),
                    websocketSubscriptions: [
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        ),
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        )
                    ],
                    websocketUrl: "websocket_url"
                )),
                id: "id",
                object: TradingAccountObject.tradingAccount,
                provider: TradingAccountProvider.hyperliquid,
                spot: Nullable<TradingSpotAccount>.value(TradingSpotAccount(
                    holdings: [
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            costBasis: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                        ),
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            costBasis: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                        )
                    ]
                )),
                userId: Nullable<String>.value("user_id")
            )),
            useLogoAsOpengraphImageFallback: true,
            verification: [
                "verification": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            volumeL30DUsd: Nullable<Double>.value(1.1),
            volumeUsd: Nullable<Double>.value(1.1),
            wallet: Nullable<AccountWallet>.value(AccountWallet(
                address: "address",
                id: "id",
                network: AccountWalletNetwork.solana
            )),
            website: Nullable<String>.value("website"),
            whopPartnerEnabledAt: Optional(Nullable<String>.value("whop_partner_enabled_at"))
        )
        let response = try await client.accounts.create(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func me1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_spend_usd": 0,
                  "average_review_rating": 0,
                  "balances": [
                    {
                      "balance": "1500.0",
                      "breakdown": {
                        "available": "1500.0",
                        "finishing_settlement": "0",
                        "in_transit": "0",
                        "pending": "0",
                        "pending_settlements": [
                          {
                            "amount": "0.0",
                            "date": "2026-01-01"
                          }
                        ],
                        "perps": "0",
                        "reserve": "0"
                      },
                      "icon_url": "https://assets.whop.com/tokens/usdt.png",
                      "name": "Tether USD",
                      "price_usd": 1,
                      "symbol": "USDT",
                      "value_usd": "1500.00"
                    }
                  ],
                  "banner_image_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "business_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "4180 Burnet Rd",
                    "line2": "Suite 2",
                    "postal_code": "78756",
                    "state": "TX"
                  },
                  "business_name": "Shine Time Auto Detailing, LLC",
                  "business_type": "services",
                  "can_transfer_pending_balance_to_children": false,
                  "cancellation_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "capabilities": {
                    "accept_bank_payments": "active",
                    "accept_bnpl_payments": "active",
                    "accept_card_payments": "active",
                    "accept_card_present_payments": "active",
                    "bank_deposit": "active",
                    "card_deposit": "active",
                    "card_issuing": "active",
                    "crypto_deposit": "active",
                    "crypto_payout": "active",
                    "instant_payout": "active",
                    "run_ads": "active",
                    "standard_payout": "active",
                    "transfer": "active"
                  },
                  "card_present_readiness": [
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "AT"
                      ]
                    }
                  ],
                  "cards": {
                    "decline_reason": "compromised_identity",
                    "kind": "individual",
                    "status": "approved"
                  },
                  "collect_vat_id": false,
                  "company_formation": {
                    "documents": [
                      {
                        "id": "file_xxxxxxxxxxxxxx",
                        "name": "Articles of Organization",
                        "type": "articles_of_organization",
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/audio/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                      }
                    ],
                    "ein_registered": false,
                    "legal_name": "Shine Time Auto Detailing, LLC",
                    "signatures": {
                      "form8821": {
                        "expires_at": "2026-01-01T12:00:00.000Z",
                        "status": "pending",
                        "url": "https://sign.doola.com/shine-time-auto-detailing/form8821"
                      },
                      "ss4": {
                        "expires_at": "2026-01-01T12:00:00.000Z",
                        "status": "pending",
                        "url": "https://sign.doola.com/shine-time-auto-detailing/form8821"
                      }
                    },
                    "state_registered": true,
                    "status": "draft"
                  },
                  "country": "us",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customers_l30d": 1,
                  "deleted_at": "2026-01-01T12:00:00.000Z",
                  "description": "Mobile ceramic coating, paint correction, and interior detailing across the Austin metro.",
                  "dispute_fighter_enabled": false,
                  "dispute_rate": 0,
                  "economic_intelligence": false,
                  "email": "marcus@shinetime.example",
                  "eula": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "external_id": "connected_account_123",
                  "financing": {
                    "application_id": "inrq_xxxxxxxxxxxxxx",
                    "status": "requires_collection"
                  },
                  "funds_release_at": "funds_release_at",
                  "home_preferences": [
                    "hide_member_count"
                  ],
                  "id": "biz_xxxxxxxxxxxxxx",
                  "industry_type": "car_detailing",
                  "invoice_prefix": "INV",
                  "level": {
                    "account_level": 0,
                    "current": 0,
                    "points": 0,
                    "points_by_source": {
                      "actions": 0,
                      "ads": 0,
                      "cards": 0,
                      "partners": 0,
                      "trading": 0
                    },
                    "resets_at": "2026-01-01T12:00:00.000Z"
                  },
                  "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "merchant_of_record": "whop",
                  "metadata": {
                    "external_id": "connected_account_123"
                  },
                  "negative_balance_liability": "whop",
                  "onboarding_type": "platform",
                  "opengraph_image_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "opengraph_image_variant": "white",
                  "orchestration_enabled": true,
                  "other_business_description": "other_business_description",
                  "other_industry_description": "other_industry_description",
                  "owner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "parent_account": {
                    "fees": {
                      "crypto_swap_markup": {
                        "fixed_fee_usd": 0,
                        "percentage_fee": 3
                      },
                      "transfer_markup": {
                        "fixed_fee_usd": 0,
                        "percentage_fee": 0
                      }
                    },
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-holdings",
                    "title": "Shine Time Holdings"
                  },
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "email": "email",
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "referring_account": {
                      "id": "biz_xxxxxxxxxxxxxx",
                      "title": "Shine Time Auto Detailing"
                    },
                    "username": "username",
                    "whop_partner_verified_at": "whop_partner_verified_at"
                  },
                  "payment_controls": {
                    "checkout_limit": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "dispute_alert_auto_refund": {
                      "locked": false,
                      "threshold_usd": 500
                    },
                    "dispute_alert_fee_usd": 29,
                    "dispute_insurance": {
                      "enrolled": true,
                      "status": "calibrating"
                    },
                    "enforce_3ds": false,
                    "financing_disabled": false,
                    "high_risk_processing_fee_percentage": 0,
                    "payment_method_warnings": [
                      {
                        "key": "value"
                      }
                    ],
                    "pending_auto_topup_fee_percentage": 2,
                    "pending_balance_delay_days": 0,
                    "reserve": {
                      "amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "hold_period_days": 14,
                      "percentage": 15,
                      "set_by": "whop"
                    },
                    "resolution_center_auto_refund": {
                      "card_threshold_usd": 49.99,
                      "financing_threshold_usd": 25,
                      "locked": false,
                      "message": "We refunded your payment. Sorry it didn't work out.",
                      "paypal_threshold_usd": 40
                    },
                    "restricted_payment_methods": [
                      "card_visa"
                    ],
                    "undated_pending_reason": "kyc_incomplete",
                    "withdrawal_schedule": {
                      "day": 1,
                      "frequency": "manual",
                      "next_payout_date": "next_payout_date"
                    }
                  },
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "platform_credits": [
                    {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  ],
                  "privacy_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "product_tax_code": {
                    "id": "ptc_xxxxxxxxxxxxxx",
                    "name": "Services",
                    "product_type": "services"
                  },
                  "published_reviews_count": 0,
                  "recommended_actions": [
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    }
                  ],
                  "reports": {
                    "direct_count": 0,
                    "total_count": 0
                  },
                  "require_2fa": false,
                  "required_actions": [
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "standard_payout"
                      ],
                      "cta": "https://whop.com/dashboard/biz_xxxxxxxxxxxxxx/balance/",
                      "cta_label": "Verify now",
                      "description": "Complete verification to withdraw your earnings.",
                      "icon_url": "https://whop.com/illustrations/orange/shield.svg",
                      "status": "required",
                      "title": "Complete your identity verification"
                    }
                  ],
                  "return_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "rewards": [
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "qualification_progress": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "status": "in_progress"
                    }
                  ],
                  "route": "jordan",
                  "send_customer_emails": false,
                  "shipping_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "show_joined_whops": true,
                  "show_reviews_dtc": true,
                  "show_user_directory": true,
                  "social_links": [
                    {
                      "id": "social_1",
                      "title": "@shinetimedetail",
                      "url": "https://instagram.com/shinetimedetail",
                      "website": "x"
                    }
                  ],
                  "statement_descriptor": "BUSINESS",
                  "status": "active",
                  "status_reason": "Suspended - Fraudulent activity",
                  "store_page_config": {
                    "accent_color": "ruby",
                    "layout": "featured",
                    "profile_variant": "personal",
                    "whop_affiliate_link": true
                  },
                  "target_audience": "Owners of new and enthusiast vehicles in Austin, TX",
                  "tax_collection_enabled_states": [
                    "AL"
                  ],
                  "tax_identifiers": [
                    {
                      "id": "txid_xxxxxxxxxxxxxx",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "DE123456789",
                      "validation": {
                        "reason": null,
                        "status": "unverified"
                      }
                    }
                  ],
                  "tax_remitted_by": "whop",
                  "tax_type": "inclusive",
                  "terms_of_service": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "three_ds_level": "mandate_challenge",
                  "title": "Shine Time Auto Detailing",
                  "total_earned_usd": 0,
                  "total_usd": "50.00",
                  "trading": {
                    "account_id": "account_id",
                    "hyperliquid": {
                      "address": "address",
                      "depositable": "depositable",
                      "margin_summary": {
                        "account_value": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "total_margin_used": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "total_position_notional": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "withdrawable": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        }
                      },
                      "positions": [
                        {
                          "entry_price": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "hyperliquid": {
                            "cumulative_funding": {
                              "all_time": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "since_change": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "since_open": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              }
                            },
                            "leverage": {
                              "type": "cross",
                              "value": 1
                            },
                            "liquidation_price": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "margin_used": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "return_on_equity": "return_on_equity"
                          },
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          }
                        }
                      ],
                      "websocket_subscriptions": [
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        }
                      ],
                      "websocket_url": "websocket_url"
                    },
                    "id": "id",
                    "object": "trading_account",
                    "provider": "hyperliquid",
                    "spot": {
                      "holdings": [
                        {
                          "average_entry_price": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "cost_basis": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "unrealized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "unrealized_pnl_percentage": null
                        }
                      ]
                    },
                    "user_id": "user_id"
                  },
                  "use_logo_as_opengraph_image_fallback": false,
                  "verification": {
                    "business": null,
                    "individual": null
                  },
                  "volume_l30d_usd": 0,
                  "volume_usd": 1.1,
                  "wallet": {
                    "address": "0xabc123",
                    "id": "cwal_xxxxxxxxxxxxxx",
                    "network": "solana"
                  },
                  "website": "https://shinetimedetail.com",
                  "whop_partner_enabled_at": "whop_partner_enabled_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Account(
            adsSpendUsd: Nullable<Double>.value(0),
            averageReviewRating: 0,
            balances: [
                AccountBalanceToken(
                    balance: "1500.0",
                    breakdown: AccountBalanceBreakdown(
                        available: "1500.0",
                        finishingSettlement: "0",
                        inTransit: "0",
                        pending: "0",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "0.0",
                                date: "2026-01-01"
                            )
                        ],
                        perps: "0",
                        reserve: "0"
                    ),
                    iconUrl: Nullable<String>.value("https://assets.whop.com/tokens/usdt.png"),
                    name: "Tether USD",
                    priceUsd: Nullable<Double>.value(1),
                    symbol: "USDT",
                    valueUsd: Nullable<String>.value("1500.00")
                )
            ],
            bannerImageUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            businessAddress: Nullable<[String: JSONValue]>.value([
                "city": JSONValue.string("Austin"), 
                "country": JSONValue.string("US"), 
                "line1": JSONValue.string("4180 Burnet Rd"), 
                "line2": JSONValue.string("Suite 2"), 
                "postal_code": JSONValue.string("78756"), 
                "state": JSONValue.string("TX")
            ]),
            businessName: Nullable<String>.value("Shine Time Auto Detailing, LLC"),
            businessType: Nullable<String>.value("services"),
            canTransferPendingBalanceToChildren: false,
            cancellationPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            capabilities: Nullable<AccountCapabilities>.value(AccountCapabilities(
                acceptBankPayments: AccountCapabilitiesAcceptBankPayments.active,
                acceptBnplPayments: AccountCapabilitiesAcceptBnplPayments.active,
                acceptCardPayments: AccountCapabilitiesAcceptCardPayments.active,
                acceptCardPresentPayments: AccountCapabilitiesAcceptCardPresentPayments.active,
                bankDeposit: AccountCapabilitiesBankDeposit.active,
                cardDeposit: AccountCapabilitiesCardDeposit.active,
                cardIssuing: AccountCapabilitiesCardIssuing.active,
                cryptoDeposit: AccountCapabilitiesCryptoDeposit.active,
                cryptoPayout: AccountCapabilitiesCryptoPayout.active,
                instantPayout: AccountCapabilitiesInstantPayout.active,
                runAds: AccountCapabilitiesRunAds.active,
                standardPayout: AccountCapabilitiesStandardPayout.active,
                transfer: AccountCapabilitiesTransfer.active
            )),
            cardPresentReadiness: Nullable<[AccountCardPresentReadiness]>.value([
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "AT"
                    ]
                )
            ]),
            cards: Nullable<AccountCards>.value(AccountCards(
                declineReason: Nullable<AccountCardsDeclineReason>.value(AccountCardsDeclineReason.compromisedIdentity),
                kind: Nullable<AccountCardsKind>.value(AccountCardsKind.individual),
                status: AccountCardsStatus.approved
            )),
            collectVatId: false,
            companyFormation: AccountCompanyFormation(
                documents: Optional([
                    AccountCompanyFormationDocument(
                        id: "file_xxxxxxxxxxxxxx",
                        name: "Articles of Organization",
                        type: "articles_of_organization",
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/audio/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                    )
                ]),
                einRegistered: Optional(false),
                legalName: Optional(Nullable<String>.value("Shine Time Auto Detailing, LLC")),
                signatures: Optional(AccountCompanyFormationSignatures(
                    form8821: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("2026-01-01T12:00:00.000Z"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("https://sign.doola.com/shine-time-auto-detailing/form8821")
                    )),
                    ss4: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("2026-01-01T12:00:00.000Z"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("https://sign.doola.com/shine-time-auto-detailing/form8821")
                    ))
                )),
                stateRegistered: Optional(true),
                status: Optional(AccountCompanyFormationStatus.draft)
            ),
            country: Nullable<String>.value("us"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customersL30D: Nullable<Int>.value(1),
            deletedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            description: Nullable<String>.value("Mobile ceramic coating, paint correction, and interior detailing across the Austin metro."),
            disputeFighterEnabled: false,
            disputeRate: Nullable<Double>.value(0),
            economicIntelligence: false,
            email: Nullable<String>.value("marcus@shinetime.example"),
            eula: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            externalId: Nullable<String>.value("connected_account_123"),
            financing: Nullable<AccountFinancing>.value(AccountFinancing(
                applicationId: "inrq_xxxxxxxxxxxxxx",
                status: AccountFinancingStatus.requiresCollection
            )),
            fundsReleaseAt: Nullable<String>.value("funds_release_at"),
            homePreferences: [
                AccountHomePreferencesItem.hideMemberCount
            ],
            id: "biz_xxxxxxxxxxxxxx",
            industryType: Nullable<String>.value("car_detailing"),
            invoicePrefix: Nullable<String>.value("INV"),
            level: Nullable<AccountLevel>.value(AccountLevel(
                accountLevel: 0,
                current: 0,
                points: 0,
                pointsBySource: OwnerLevelPoints(
                    actions: 0,
                    ads: 0,
                    cards: 0,
                    partners: 0,
                    trading: 0
                ),
                resetsAt: "2026-01-01T12:00:00.000Z"
            )),
            logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            merchantOfRecord: Nullable<AccountMerchantOfRecord>.value(AccountMerchantOfRecord.whop),
            metadata: [
                "external_id": JSONValue.string("connected_account_123")
            ],
            negativeBalanceLiability: Nullable<AccountNegativeBalanceLiability>.value(AccountNegativeBalanceLiability.whop),
            onboardingType: Nullable<AccountOnboardingType>.value(AccountOnboardingType.platform),
            opengraphImageUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            opengraphImageVariant: Nullable<AccountOpengraphImageVariant>.value(AccountOpengraphImageVariant.white),
            orchestrationEnabled: true,
            otherBusinessDescription: Nullable<String>.value("other_business_description"),
            otherIndustryDescription: Nullable<String>.value("other_industry_description"),
            owner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            parentAccount: Nullable<AccountParent>.value(AccountParent(
                fees: Optional([
                    "crypto_swap_markup": AccountParentFeesValue(
                        fixedFeeUsd: 0,
                        percentageFee: 3
                    ), 
                    "transfer_markup": AccountParentFeesValue(
                        fixedFeeUsd: 0,
                        percentageFee: 0
                    )
                ]),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-holdings",
                title: "Shine Time Holdings"
            )),
            partner: Optional(Nullable<AccountPartner>.value(AccountPartner(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                email: Nullable<String>.value("email"),
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                    id: "biz_xxxxxxxxxxxxxx",
                    title: "Shine Time Auto Detailing"
                )),
                username: "username",
                whopPartnerVerifiedAt: Nullable<String>.value("whop_partner_verified_at")
            ))),
            paymentControls: Nullable<AccountPaymentControls>.value(AccountPaymentControls(
                checkoutLimit: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl(
                    locked: false,
                    thresholdUsd: Nullable<Double>.value(500)
                ),
                disputeAlertFeeUsd: Nullable<Double>.value(29),
                disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                    enrolled: true,
                    status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
                )),
                enforce3Ds: false,
                financingDisabled: false,
                highRiskProcessingFeePercentage: 0,
                paymentMethodWarnings: [
                    [
                        "key": JSONValue.string("value")
                    ]
                ],
                pendingAutoTopupFeePercentage: 2,
                pendingBalanceDelayDays: 0,
                reserve: AccountReserveControl(
                    amount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    holdPeriodDays: 14,
                    percentage: Nullable<Double>.value(15),
                    setBy: AccountReserveControlSetBy.whop
                ),
                resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl(
                    cardThresholdUsd: Nullable<Double>.value(49.99),
                    financingThresholdUsd: Nullable<Double>.value(25),
                    locked: false,
                    message: Nullable<String>.value("We refunded your payment. Sorry it didn't work out."),
                    paypalThresholdUsd: Nullable<Double>.value(40)
                ),
                restrictedPaymentMethods: [
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa
                ],
                undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>.value(AccountPaymentControlsUndatedPendingReason.kycIncomplete),
                withdrawalSchedule: AccountWithdrawalScheduleControl(
                    day: Nullable<Int>.value(1),
                    frequency: AccountWithdrawalScheduleControlFrequency.manual,
                    nextPayoutDate: Nullable<String>.value("next_payout_date")
                )
            )),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            platformCredits: [
                Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            ],
            privacyPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            productTaxCode: Nullable<[String: JSONValue]>.value([
                "id": JSONValue.string("ptc_xxxxxxxxxxxxxx"), 
                "name": JSONValue.string("Services"), 
                "product_type": JSONValue.string("services")
            ]),
            publishedReviewsCount: 0,
            recommendedActions: Nullable<[AccountRecommendedAction]>.value([
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                )
            ]),
            reports: Optional(TeamReports(
                directCount: 0,
                totalCount: 0
            )),
            require2Fa: false,
            requiredActions: Nullable<[AccountRequiredAction]>.value([
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "standard_payout"
                    ],
                    cta: Nullable<String>.value("https://whop.com/dashboard/biz_xxxxxxxxxxxxxx/balance/"),
                    ctaLabel: "Verify now",
                    description: "Complete verification to withdraw your earnings.",
                    iconUrl: Nullable<String>.value("https://whop.com/illustrations/orange/shield.svg"),
                    status: AccountRequiredActionStatus.required,
                    title: "Complete your identity verification"
                )
            ]),
            returnPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            rewards: Optional([
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    qualificationProgress: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                )
            ]),
            route: "jordan",
            sendCustomerEmails: false,
            shippingPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            showJoinedWhops: true,
            showReviewsDtc: true,
            showUserDirectory: true,
            socialLinks: [
                AccountSocialLink(
                    id: "social_1",
                    title: Nullable<String>.value("@shinetimedetail"),
                    url: "https://instagram.com/shinetimedetail",
                    website: AccountSocialLinkWebsite.x
                )
            ],
            statementDescriptor: Nullable<String>.value("BUSINESS"),
            status: Nullable<String>.value("active"),
            statusReason: Nullable<String>.value("Suspended - Fraudulent activity"),
            storePageConfig: AccountStorePageConfig(
                accentColor: Nullable<AccountStorePageConfigAccentColor>.value(AccountStorePageConfigAccentColor.ruby),
                layout: Nullable<AccountStorePageConfigLayout>.value(AccountStorePageConfigLayout.featured),
                profileVariant: Nullable<AccountStorePageConfigProfileVariant>.value(AccountStorePageConfigProfileVariant.personal),
                whopAffiliateLink: true
            ),
            targetAudience: Nullable<String>.value("Owners of new and enthusiast vehicles in Austin, TX"),
            taxCollectionEnabledStates: [
                "AL"
            ],
            taxIdentifiers: [
                AccountTaxIdentifier(
                    id: "txid_xxxxxxxxxxxxxx",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "DE123456789",
                    validation: AccountTaxValidation(
                        reason: .null,
                        status: AccountTaxValidationStatus.unverified
                    )
                )
            ],
            taxRemittedBy: Nullable<AccountTaxRemittedBy>.value(AccountTaxRemittedBy.whop),
            taxType: Nullable<AccountTaxType>.value(AccountTaxType.inclusive),
            termsOfService: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            threeDsLevel: Nullable<AccountThreeDsLevel>.value(AccountThreeDsLevel.mandateChallenge),
            title: "Shine Time Auto Detailing",
            totalEarnedUsd: Nullable<Double>.value(0),
            totalUsd: Nullable<String>.value("50.00"),
            trading: Nullable<TradingAccount>.value(TradingAccount(
                accountId: Nullable<String>.value("account_id"),
                hyperliquid: Nullable<TradingHyperliquidAccount>.value(TradingHyperliquidAccount(
                    address: "address",
                    depositable: Nullable<String>.value("depositable"),
                    marginSummary: Nullable<TradingMarginSummary>.value(TradingMarginSummary(
                        accountValue: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        totalMarginUsed: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        totalPositionNotional: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        withdrawable: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        )
                    )),
                    positions: Nullable<[TradingPosition]>.value([
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            hyperliquid: Nullable<TradingHyperliquidPosition>.value(TradingHyperliquidPosition(
                                cumulativeFunding: TradingCumulativeFunding(
                                    allTime: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    sinceChange: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    sinceOpen: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    ))
                                ),
                                leverage: TradingPositionLeverage(
                                    type: TradingPositionLeverageType.cross,
                                    value: 1
                                ),
                                liquidationPrice: Nullable<Money>.value(Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                )),
                                marginUsed: Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                ),
                                returnOnEquity: "return_on_equity"
                            )),
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )
                        )
                    ]),
                    websocketSubscriptions: [
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        )
                    ],
                    websocketUrl: "websocket_url"
                )),
                id: "id",
                object: TradingAccountObject.tradingAccount,
                provider: TradingAccountProvider.hyperliquid,
                spot: Nullable<TradingSpotAccount>.value(TradingSpotAccount(
                    holdings: [
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            costBasis: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            unrealizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            unrealizedPnlPercentage: .null
                        )
                    ]
                )),
                userId: Nullable<String>.value("user_id")
            )),
            useLogoAsOpengraphImageFallback: false,
            verification: [
                "business": JSONValue.value, 
                "individual": JSONValue.value
            ],
            volumeL30DUsd: Nullable<Double>.value(0),
            volumeUsd: Nullable<Double>.value(1.1),
            wallet: Nullable<AccountWallet>.value(AccountWallet(
                address: "0xabc123",
                id: "cwal_xxxxxxxxxxxxxx",
                network: AccountWalletNetwork.solana
            )),
            website: Nullable<String>.value("https://shinetimedetail.com"),
            whopPartnerEnabledAt: Optional(Nullable<String>.value("whop_partner_enabled_at"))
        )
        let response = try await client.accounts.me(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func me2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_spend_usd": 1.1,
                  "average_review_rating": 1.1,
                  "balances": [
                    {
                      "balance": "balance",
                      "breakdown": {
                        "available": "available",
                        "finishing_settlement": "finishing_settlement",
                        "in_transit": "in_transit",
                        "pending": "pending",
                        "pending_settlements": [
                          {
                            "amount": "amount",
                            "date": "date"
                          },
                          {
                            "amount": "amount",
                            "date": "date"
                          }
                        ],
                        "perps": "perps",
                        "reserve": "reserve"
                      },
                      "icon_url": "icon_url",
                      "name": "name",
                      "price_usd": 1.1,
                      "symbol": "symbol",
                      "value_usd": "value_usd"
                    },
                    {
                      "balance": "balance",
                      "breakdown": {
                        "available": "available",
                        "finishing_settlement": "finishing_settlement",
                        "in_transit": "in_transit",
                        "pending": "pending",
                        "pending_settlements": [
                          {
                            "amount": "amount",
                            "date": "date"
                          },
                          {
                            "amount": "amount",
                            "date": "date"
                          }
                        ],
                        "perps": "perps",
                        "reserve": "reserve"
                      },
                      "icon_url": "icon_url",
                      "name": "name",
                      "price_usd": 1.1,
                      "symbol": "symbol",
                      "value_usd": "value_usd"
                    }
                  ],
                  "banner_image_url": "banner_image_url",
                  "business_address": {
                    "business_address": {
                      "key": "value"
                    }
                  },
                  "business_name": "business_name",
                  "business_type": "business_type",
                  "can_transfer_pending_balance_to_children": true,
                  "cancellation_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "capabilities": {
                    "accept_bank_payments": "active",
                    "accept_bnpl_payments": "active",
                    "accept_card_payments": "active",
                    "accept_card_present_payments": "active",
                    "bank_deposit": "active",
                    "card_deposit": "active",
                    "card_issuing": "active",
                    "crypto_deposit": "active",
                    "crypto_payout": "active",
                    "instant_payout": "active",
                    "run_ads": "active",
                    "standard_payout": "active",
                    "transfer": "active"
                  },
                  "card_present_readiness": [
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "supported_countries",
                        "supported_countries"
                      ]
                    },
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "supported_countries",
                        "supported_countries"
                      ]
                    }
                  ],
                  "cards": {
                    "decline_reason": "compromised_identity",
                    "kind": "individual",
                    "status": "approved"
                  },
                  "collect_vat_id": true,
                  "company_formation": {
                    "documents": [
                      {
                        "id": "id",
                        "name": "name",
                        "type": "type",
                        "url": "url"
                      },
                      {
                        "id": "id",
                        "name": "name",
                        "type": "type",
                        "url": "url"
                      }
                    ],
                    "ein_registered": true,
                    "legal_name": "legal_name",
                    "signatures": {
                      "form8821": {
                        "expires_at": "expires_at",
                        "status": "pending",
                        "url": "url"
                      },
                      "ss4": {
                        "expires_at": "expires_at",
                        "status": "pending",
                        "url": "url"
                      }
                    },
                    "state_registered": true,
                    "status": "draft"
                  },
                  "country": "country",
                  "created_at": "created_at",
                  "customers_l30d": 1,
                  "deleted_at": "deleted_at",
                  "description": "description",
                  "dispute_fighter_enabled": true,
                  "dispute_rate": 1.1,
                  "economic_intelligence": true,
                  "email": "email",
                  "eula": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "external_id": "external_id",
                  "financing": {
                    "application_id": "application_id",
                    "status": "requires_collection"
                  },
                  "funds_release_at": "funds_release_at",
                  "home_preferences": [
                    "hide_member_count",
                    "hide_member_count"
                  ],
                  "id": "id",
                  "industry_type": "industry_type",
                  "invoice_prefix": "invoice_prefix",
                  "level": {
                    "account_level": 1,
                    "current": 1,
                    "points": 1,
                    "points_by_source": {
                      "actions": 1,
                      "ads": 1,
                      "cards": 1,
                      "partners": 1,
                      "trading": 1
                    },
                    "resets_at": "resets_at"
                  },
                  "logo_url": "logo_url",
                  "merchant_of_record": "whop",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "negative_balance_liability": "whop",
                  "onboarding_type": "platform",
                  "opengraph_image_url": "opengraph_image_url",
                  "opengraph_image_variant": "white",
                  "orchestration_enabled": true,
                  "other_business_description": "other_business_description",
                  "other_industry_description": "other_industry_description",
                  "owner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "parent_account": {
                    "fees": {
                      "fees": {
                        "fixed_fee_usd": 1.1,
                        "percentage_fee": 1.1
                      }
                    },
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "email": "email",
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "referring_account": {
                      "id": "id",
                      "title": "title"
                    },
                    "username": "username",
                    "whop_partner_verified_at": "whop_partner_verified_at"
                  },
                  "payment_controls": {
                    "checkout_limit": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "dispute_alert_auto_refund": {
                      "locked": true,
                      "threshold_usd": 1.1
                    },
                    "dispute_alert_fee_usd": 1.1,
                    "dispute_insurance": {
                      "enrolled": true,
                      "status": "calibrating"
                    },
                    "enforce_3ds": true,
                    "financing_disabled": true,
                    "high_risk_processing_fee_percentage": 1.1,
                    "payment_method_warnings": [
                      {
                        "payment_method_warnings": {
                          "key": "value"
                        }
                      },
                      {
                        "payment_method_warnings": {
                          "key": "value"
                        }
                      }
                    ],
                    "pending_auto_topup_fee_percentage": 1.1,
                    "pending_balance_delay_days": 1,
                    "reserve": {
                      "amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "hold_period_days": 1,
                      "percentage": 1.1,
                      "set_by": "whop"
                    },
                    "resolution_center_auto_refund": {
                      "card_threshold_usd": 1.1,
                      "financing_threshold_usd": 1.1,
                      "locked": true,
                      "message": "message",
                      "paypal_threshold_usd": 1.1
                    },
                    "restricted_payment_methods": [
                      "card_visa",
                      "card_visa"
                    ],
                    "undated_pending_reason": "kyc_incomplete",
                    "withdrawal_schedule": {
                      "day": 1,
                      "frequency": "manual",
                      "next_payout_date": "next_payout_date"
                    }
                  },
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "platform_credits": [
                    {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  ],
                  "privacy_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "product_tax_code": {
                    "product_tax_code": {
                      "key": "value"
                    }
                  },
                  "published_reviews_count": 1,
                  "recommended_actions": [
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    },
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    }
                  ],
                  "reports": {
                    "direct_count": 1,
                    "total_count": 1
                  },
                  "require_2fa": true,
                  "required_actions": [
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "status": "required",
                      "title": "title"
                    },
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "status": "required",
                      "title": "title"
                    }
                  ],
                  "return_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "rewards": [
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_progress": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "status": "in_progress"
                    },
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_progress": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "status": "in_progress"
                    }
                  ],
                  "route": "route",
                  "send_customer_emails": true,
                  "shipping_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "show_joined_whops": true,
                  "show_reviews_dtc": true,
                  "show_user_directory": true,
                  "social_links": [
                    {
                      "id": "id",
                      "title": "title",
                      "url": "url",
                      "website": "x"
                    },
                    {
                      "id": "id",
                      "title": "title",
                      "url": "url",
                      "website": "x"
                    }
                  ],
                  "statement_descriptor": "statement_descriptor",
                  "status": "status",
                  "status_reason": "status_reason",
                  "store_page_config": {
                    "accent_color": "ruby",
                    "layout": "featured",
                    "profile_variant": "personal",
                    "whop_affiliate_link": true
                  },
                  "target_audience": "target_audience",
                  "tax_collection_enabled_states": [
                    "tax_collection_enabled_states",
                    "tax_collection_enabled_states"
                  ],
                  "tax_identifiers": [
                    {
                      "id": "id",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "tax_id_value",
                      "validation": {
                        "reason": "invalid_format",
                        "status": "unverified"
                      }
                    },
                    {
                      "id": "id",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "tax_id_value",
                      "validation": {
                        "reason": "invalid_format",
                        "status": "unverified"
                      }
                    }
                  ],
                  "tax_remitted_by": "whop",
                  "tax_type": "inclusive",
                  "terms_of_service": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "three_ds_level": "mandate_challenge",
                  "title": "title",
                  "total_earned_usd": 1.1,
                  "total_usd": "total_usd",
                  "trading": {
                    "account_id": "account_id",
                    "hyperliquid": {
                      "address": "address",
                      "depositable": "depositable",
                      "margin_summary": {
                        "account_value": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "total_margin_used": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "total_position_notional": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "withdrawable": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        }
                      },
                      "positions": [
                        {
                          "entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "hyperliquid": null,
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        },
                        {
                          "entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "hyperliquid": null,
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        }
                      ],
                      "websocket_subscriptions": [
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        },
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        }
                      ],
                      "websocket_url": "websocket_url"
                    },
                    "id": "id",
                    "object": "trading_account",
                    "provider": "hyperliquid",
                    "spot": {
                      "holdings": [
                        {
                          "average_entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "cost_basis": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl_percentage": 1.1
                        },
                        {
                          "average_entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "cost_basis": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl_percentage": 1.1
                        }
                      ]
                    },
                    "user_id": "user_id"
                  },
                  "use_logo_as_opengraph_image_fallback": true,
                  "verification": {
                    "verification": {
                      "key": "value"
                    }
                  },
                  "volume_l30d_usd": 1.1,
                  "volume_usd": 1.1,
                  "wallet": {
                    "address": "address",
                    "id": "id",
                    "network": "solana"
                  },
                  "website": "website",
                  "whop_partner_enabled_at": "whop_partner_enabled_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Account(
            adsSpendUsd: Nullable<Double>.value(1.1),
            averageReviewRating: 1.1,
            balances: [
                AccountBalanceToken(
                    balance: "balance",
                    breakdown: AccountBalanceBreakdown(
                        available: "available",
                        finishingSettlement: "finishing_settlement",
                        inTransit: "in_transit",
                        pending: "pending",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            ),
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            )
                        ],
                        perps: "perps",
                        reserve: "reserve"
                    ),
                    iconUrl: Nullable<String>.value("icon_url"),
                    name: "name",
                    priceUsd: Nullable<Double>.value(1.1),
                    symbol: "symbol",
                    valueUsd: Nullable<String>.value("value_usd")
                ),
                AccountBalanceToken(
                    balance: "balance",
                    breakdown: AccountBalanceBreakdown(
                        available: "available",
                        finishingSettlement: "finishing_settlement",
                        inTransit: "in_transit",
                        pending: "pending",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            ),
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            )
                        ],
                        perps: "perps",
                        reserve: "reserve"
                    ),
                    iconUrl: Nullable<String>.value("icon_url"),
                    name: "name",
                    priceUsd: Nullable<Double>.value(1.1),
                    symbol: "symbol",
                    valueUsd: Nullable<String>.value("value_usd")
                )
            ],
            bannerImageUrl: Nullable<String>.value("banner_image_url"),
            businessAddress: Nullable<[String: JSONValue]>.value([
                "business_address": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            businessName: Nullable<String>.value("business_name"),
            businessType: Nullable<String>.value("business_type"),
            canTransferPendingBalanceToChildren: true,
            cancellationPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            capabilities: Nullable<AccountCapabilities>.value(AccountCapabilities(
                acceptBankPayments: AccountCapabilitiesAcceptBankPayments.active,
                acceptBnplPayments: AccountCapabilitiesAcceptBnplPayments.active,
                acceptCardPayments: AccountCapabilitiesAcceptCardPayments.active,
                acceptCardPresentPayments: AccountCapabilitiesAcceptCardPresentPayments.active,
                bankDeposit: AccountCapabilitiesBankDeposit.active,
                cardDeposit: AccountCapabilitiesCardDeposit.active,
                cardIssuing: AccountCapabilitiesCardIssuing.active,
                cryptoDeposit: AccountCapabilitiesCryptoDeposit.active,
                cryptoPayout: AccountCapabilitiesCryptoPayout.active,
                instantPayout: AccountCapabilitiesInstantPayout.active,
                runAds: AccountCapabilitiesRunAds.active,
                standardPayout: AccountCapabilitiesStandardPayout.active,
                transfer: AccountCapabilitiesTransfer.active
            )),
            cardPresentReadiness: Nullable<[AccountCardPresentReadiness]>.value([
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "supported_countries",
                        "supported_countries"
                    ]
                ),
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "supported_countries",
                        "supported_countries"
                    ]
                )
            ]),
            cards: Nullable<AccountCards>.value(AccountCards(
                declineReason: Nullable<AccountCardsDeclineReason>.value(AccountCardsDeclineReason.compromisedIdentity),
                kind: Nullable<AccountCardsKind>.value(AccountCardsKind.individual),
                status: AccountCardsStatus.approved
            )),
            collectVatId: true,
            companyFormation: AccountCompanyFormation(
                documents: Optional([
                    AccountCompanyFormationDocument(
                        id: "id",
                        name: "name",
                        type: "type",
                        url: "url"
                    ),
                    AccountCompanyFormationDocument(
                        id: "id",
                        name: "name",
                        type: "type",
                        url: "url"
                    )
                ]),
                einRegistered: Optional(true),
                legalName: Optional(Nullable<String>.value("legal_name")),
                signatures: Optional(AccountCompanyFormationSignatures(
                    form8821: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("expires_at"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("url")
                    )),
                    ss4: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("expires_at"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("url")
                    ))
                )),
                stateRegistered: Optional(true),
                status: Optional(AccountCompanyFormationStatus.draft)
            ),
            country: Nullable<String>.value("country"),
            createdAt: "created_at",
            customersL30D: Nullable<Int>.value(1),
            deletedAt: Nullable<String>.value("deleted_at"),
            description: Nullable<String>.value("description"),
            disputeFighterEnabled: true,
            disputeRate: Nullable<Double>.value(1.1),
            economicIntelligence: true,
            email: Nullable<String>.value("email"),
            eula: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            externalId: Nullable<String>.value("external_id"),
            financing: Nullable<AccountFinancing>.value(AccountFinancing(
                applicationId: "application_id",
                status: AccountFinancingStatus.requiresCollection
            )),
            fundsReleaseAt: Nullable<String>.value("funds_release_at"),
            homePreferences: [
                AccountHomePreferencesItem.hideMemberCount,
                AccountHomePreferencesItem.hideMemberCount
            ],
            id: "id",
            industryType: Nullable<String>.value("industry_type"),
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            level: Nullable<AccountLevel>.value(AccountLevel(
                accountLevel: 1,
                current: 1,
                points: 1,
                pointsBySource: OwnerLevelPoints(
                    actions: 1,
                    ads: 1,
                    cards: 1,
                    partners: 1,
                    trading: 1
                ),
                resetsAt: "resets_at"
            )),
            logoUrl: Nullable<String>.value("logo_url"),
            merchantOfRecord: Nullable<AccountMerchantOfRecord>.value(AccountMerchantOfRecord.whop),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            negativeBalanceLiability: Nullable<AccountNegativeBalanceLiability>.value(AccountNegativeBalanceLiability.whop),
            onboardingType: Nullable<AccountOnboardingType>.value(AccountOnboardingType.platform),
            opengraphImageUrl: Nullable<String>.value("opengraph_image_url"),
            opengraphImageVariant: Nullable<AccountOpengraphImageVariant>.value(AccountOpengraphImageVariant.white),
            orchestrationEnabled: true,
            otherBusinessDescription: Nullable<String>.value("other_business_description"),
            otherIndustryDescription: Nullable<String>.value("other_industry_description"),
            owner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            parentAccount: Nullable<AccountParent>.value(AccountParent(
                fees: Optional([
                    "fees": AccountParentFeesValue(
                        fixedFeeUsd: 1.1,
                        percentageFee: 1.1
                    )
                ]),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            partner: Optional(Nullable<AccountPartner>.value(AccountPartner(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                email: Nullable<String>.value("email"),
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                    id: "id",
                    title: "title"
                )),
                username: "username",
                whopPartnerVerifiedAt: Nullable<String>.value("whop_partner_verified_at")
            ))),
            paymentControls: Nullable<AccountPaymentControls>.value(AccountPaymentControls(
                checkoutLimit: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl(
                    locked: true,
                    thresholdUsd: Nullable<Double>.value(1.1)
                ),
                disputeAlertFeeUsd: Nullable<Double>.value(1.1),
                disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                    enrolled: true,
                    status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
                )),
                enforce3Ds: true,
                financingDisabled: true,
                highRiskProcessingFeePercentage: 1.1,
                paymentMethodWarnings: [
                    [
                        "payment_method_warnings": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    [
                        "payment_method_warnings": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                ],
                pendingAutoTopupFeePercentage: 1.1,
                pendingBalanceDelayDays: 1,
                reserve: AccountReserveControl(
                    amount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    holdPeriodDays: 1,
                    percentage: Nullable<Double>.value(1.1),
                    setBy: AccountReserveControlSetBy.whop
                ),
                resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl(
                    cardThresholdUsd: Nullable<Double>.value(1.1),
                    financingThresholdUsd: Nullable<Double>.value(1.1),
                    locked: true,
                    message: Nullable<String>.value("message"),
                    paypalThresholdUsd: Nullable<Double>.value(1.1)
                ),
                restrictedPaymentMethods: [
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa,
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa
                ],
                undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>.value(AccountPaymentControlsUndatedPendingReason.kycIncomplete),
                withdrawalSchedule: AccountWithdrawalScheduleControl(
                    day: Nullable<Int>.value(1),
                    frequency: AccountWithdrawalScheduleControlFrequency.manual,
                    nextPayoutDate: Nullable<String>.value("next_payout_date")
                )
            )),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            platformCredits: [
                Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            ],
            privacyPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            productTaxCode: Nullable<[String: JSONValue]>.value([
                "product_tax_code": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            publishedReviewsCount: 1,
            recommendedActions: Nullable<[AccountRecommendedAction]>.value([
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                ),
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                )
            ]),
            reports: Optional(TeamReports(
                directCount: 1,
                totalCount: 1
            )),
            require2Fa: true,
            requiredActions: Nullable<[AccountRequiredAction]>.value([
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: Nullable<String>.value("cta"),
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    status: AccountRequiredActionStatus.required,
                    title: "title"
                ),
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: Nullable<String>.value("cta"),
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    status: AccountRequiredActionStatus.required,
                    title: "title"
                )
            ]),
            returnPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            rewards: Optional([
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationProgress: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                ),
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationProgress: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                )
            ]),
            route: "route",
            sendCustomerEmails: true,
            shippingPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            showJoinedWhops: true,
            showReviewsDtc: true,
            showUserDirectory: true,
            socialLinks: [
                AccountSocialLink(
                    id: "id",
                    title: Nullable<String>.value("title"),
                    url: "url",
                    website: AccountSocialLinkWebsite.x
                ),
                AccountSocialLink(
                    id: "id",
                    title: Nullable<String>.value("title"),
                    url: "url",
                    website: AccountSocialLinkWebsite.x
                )
            ],
            statementDescriptor: Nullable<String>.value("statement_descriptor"),
            status: Nullable<String>.value("status"),
            statusReason: Nullable<String>.value("status_reason"),
            storePageConfig: AccountStorePageConfig(
                accentColor: Nullable<AccountStorePageConfigAccentColor>.value(AccountStorePageConfigAccentColor.ruby),
                layout: Nullable<AccountStorePageConfigLayout>.value(AccountStorePageConfigLayout.featured),
                profileVariant: Nullable<AccountStorePageConfigProfileVariant>.value(AccountStorePageConfigProfileVariant.personal),
                whopAffiliateLink: true
            ),
            targetAudience: Nullable<String>.value("target_audience"),
            taxCollectionEnabledStates: [
                "tax_collection_enabled_states",
                "tax_collection_enabled_states"
            ],
            taxIdentifiers: [
                AccountTaxIdentifier(
                    id: "id",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "tax_id_value",
                    validation: AccountTaxValidation(
                        reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                        status: AccountTaxValidationStatus.unverified
                    )
                ),
                AccountTaxIdentifier(
                    id: "id",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "tax_id_value",
                    validation: AccountTaxValidation(
                        reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                        status: AccountTaxValidationStatus.unverified
                    )
                )
            ],
            taxRemittedBy: Nullable<AccountTaxRemittedBy>.value(AccountTaxRemittedBy.whop),
            taxType: Nullable<AccountTaxType>.value(AccountTaxType.inclusive),
            termsOfService: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            threeDsLevel: Nullable<AccountThreeDsLevel>.value(AccountThreeDsLevel.mandateChallenge),
            title: "title",
            totalEarnedUsd: Nullable<Double>.value(1.1),
            totalUsd: Nullable<String>.value("total_usd"),
            trading: Nullable<TradingAccount>.value(TradingAccount(
                accountId: Nullable<String>.value("account_id"),
                hyperliquid: Nullable<TradingHyperliquidAccount>.value(TradingHyperliquidAccount(
                    address: "address",
                    depositable: Nullable<String>.value("depositable"),
                    marginSummary: Nullable<TradingMarginSummary>.value(TradingMarginSummary(
                        accountValue: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        totalMarginUsed: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        totalPositionNotional: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        withdrawable: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )
                    )),
                    positions: Nullable<[TradingPosition]>.value([
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            hyperliquid: .null,
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        ),
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            hyperliquid: .null,
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        )
                    ]),
                    websocketSubscriptions: [
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        ),
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        )
                    ],
                    websocketUrl: "websocket_url"
                )),
                id: "id",
                object: TradingAccountObject.tradingAccount,
                provider: TradingAccountProvider.hyperliquid,
                spot: Nullable<TradingSpotAccount>.value(TradingSpotAccount(
                    holdings: [
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            costBasis: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                        ),
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            costBasis: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                        )
                    ]
                )),
                userId: Nullable<String>.value("user_id")
            )),
            useLogoAsOpengraphImageFallback: true,
            verification: [
                "verification": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            volumeL30DUsd: Nullable<Double>.value(1.1),
            volumeUsd: Nullable<Double>.value(1.1),
            wallet: Nullable<AccountWallet>.value(AccountWallet(
                address: "address",
                id: "id",
                network: AccountWalletNetwork.solana
            )),
            website: Nullable<String>.value("website"),
            whopPartnerEnabledAt: Optional(Nullable<String>.value("whop_partner_enabled_at"))
        )
        let response = try await client.accounts.me(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func search1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "id": "biz_xxxxxxxxxxxxxx",
                      "route": "biz_xxxxxxxxxxxxxx",
                      "title": "Shine Time Detailing"
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": false,
                    "has_previous_page": false,
                    "start_cursor": "WyJjdXJzb3IiLDFd"
                  }
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SearchAccountsResponse(
            data: [
                AccountSearchResult(
                    createdAt: "2026-01-01T12:00:00.000Z",
                    id: "biz_xxxxxxxxxxxxxx",
                    route: "biz_xxxxxxxxxxxxxx",
                    title: "Shine Time Detailing"
                )
            ],
            pageInfo: SearchAccountsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.accounts.search(
            query: "query",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func search2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "created_at": "created_at",
                      "id": "id",
                      "route": "route",
                      "title": "title"
                    },
                    {
                      "created_at": "created_at",
                      "id": "id",
                      "route": "route",
                      "title": "title"
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": true,
                    "has_previous_page": true,
                    "start_cursor": "start_cursor"
                  }
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SearchAccountsResponse(
            data: [
                AccountSearchResult(
                    createdAt: "created_at",
                    id: "id",
                    route: "route",
                    title: "title"
                ),
                AccountSearchResult(
                    createdAt: "created_at",
                    id: "id",
                    route: "route",
                    title: "title"
                )
            ],
            pageInfo: SearchAccountsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.accounts.search(
            query: "query",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_spend_usd": 0,
                  "average_review_rating": 0,
                  "balances": [
                    {
                      "balance": "1500.0",
                      "breakdown": {
                        "available": "1500.0",
                        "finishing_settlement": "0",
                        "in_transit": "0",
                        "pending": "0",
                        "pending_settlements": [
                          {
                            "amount": "0.0",
                            "date": "2026-01-01"
                          }
                        ],
                        "perps": "0",
                        "reserve": "0"
                      },
                      "icon_url": "https://assets.whop.com/tokens/usdt.png",
                      "name": "Tether USD",
                      "price_usd": 1,
                      "symbol": "USDT",
                      "value_usd": "1500.00"
                    }
                  ],
                  "banner_image_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "business_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "4180 Burnet Rd",
                    "line2": "Suite 2",
                    "postal_code": "78756",
                    "state": "TX"
                  },
                  "business_name": "Shine Time Auto Detailing, LLC",
                  "business_type": "services",
                  "can_transfer_pending_balance_to_children": false,
                  "cancellation_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "capabilities": {
                    "accept_bank_payments": "active",
                    "accept_bnpl_payments": "active",
                    "accept_card_payments": "active",
                    "accept_card_present_payments": "active",
                    "bank_deposit": "active",
                    "card_deposit": "active",
                    "card_issuing": "active",
                    "crypto_deposit": "active",
                    "crypto_payout": "active",
                    "instant_payout": "active",
                    "run_ads": "active",
                    "standard_payout": "active",
                    "transfer": "active"
                  },
                  "card_present_readiness": [
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "AT"
                      ]
                    }
                  ],
                  "cards": {
                    "decline_reason": "compromised_identity",
                    "kind": "individual",
                    "status": "approved"
                  },
                  "collect_vat_id": false,
                  "company_formation": {
                    "documents": [
                      {
                        "id": "file_xxxxxxxxxxxxxx",
                        "name": "Articles of Organization",
                        "type": "articles_of_organization",
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/audio/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                      }
                    ],
                    "ein_registered": false,
                    "legal_name": "Shine Time Auto Detailing, LLC",
                    "signatures": {
                      "form8821": {
                        "expires_at": "2026-01-01T12:00:00.000Z",
                        "status": "pending",
                        "url": "https://sign.doola.com/shine-time-auto-detailing/form8821"
                      },
                      "ss4": {
                        "expires_at": "2026-01-01T12:00:00.000Z",
                        "status": "pending",
                        "url": "https://sign.doola.com/shine-time-auto-detailing/form8821"
                      }
                    },
                    "state_registered": true,
                    "status": "draft"
                  },
                  "country": "us",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customers_l30d": 1,
                  "deleted_at": "2026-01-01T12:00:00.000Z",
                  "description": "Mobile ceramic coating, paint correction, and interior detailing across the Austin metro.",
                  "dispute_fighter_enabled": false,
                  "dispute_rate": 0,
                  "economic_intelligence": false,
                  "email": "marcus@shinetime.example",
                  "eula": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "external_id": "connected_account_123",
                  "financing": {
                    "application_id": "inrq_xxxxxxxxxxxxxx",
                    "status": "requires_collection"
                  },
                  "funds_release_at": "funds_release_at",
                  "home_preferences": [
                    "hide_member_count"
                  ],
                  "id": "biz_xxxxxxxxxxxxxx",
                  "industry_type": "car_detailing",
                  "invoice_prefix": "INV",
                  "level": {
                    "account_level": 0,
                    "current": 0,
                    "points": 0,
                    "points_by_source": {
                      "actions": 0,
                      "ads": 0,
                      "cards": 0,
                      "partners": 0,
                      "trading": 0
                    },
                    "resets_at": "2026-01-01T12:00:00.000Z"
                  },
                  "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "merchant_of_record": "whop",
                  "metadata": {
                    "external_id": "connected_account_123"
                  },
                  "negative_balance_liability": "whop",
                  "onboarding_type": "platform",
                  "opengraph_image_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "opengraph_image_variant": "white",
                  "orchestration_enabled": true,
                  "other_business_description": "other_business_description",
                  "other_industry_description": "other_industry_description",
                  "owner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "parent_account": {
                    "fees": {
                      "crypto_swap_markup": {
                        "fixed_fee_usd": 0,
                        "percentage_fee": 3
                      },
                      "transfer_markup": {
                        "fixed_fee_usd": 0,
                        "percentage_fee": 0
                      }
                    },
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-holdings",
                    "title": "Shine Time Holdings"
                  },
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "email": "email",
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "referring_account": {
                      "id": "biz_xxxxxxxxxxxxxx",
                      "title": "Shine Time Auto Detailing"
                    },
                    "username": "username",
                    "whop_partner_verified_at": "whop_partner_verified_at"
                  },
                  "payment_controls": {
                    "checkout_limit": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "dispute_alert_auto_refund": {
                      "locked": false,
                      "threshold_usd": 500
                    },
                    "dispute_alert_fee_usd": 29,
                    "dispute_insurance": {
                      "enrolled": true,
                      "status": "calibrating"
                    },
                    "enforce_3ds": false,
                    "financing_disabled": false,
                    "high_risk_processing_fee_percentage": 0,
                    "payment_method_warnings": [
                      {
                        "key": "value"
                      }
                    ],
                    "pending_auto_topup_fee_percentage": 2,
                    "pending_balance_delay_days": 0,
                    "reserve": {
                      "amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "hold_period_days": 14,
                      "percentage": 15,
                      "set_by": "whop"
                    },
                    "resolution_center_auto_refund": {
                      "card_threshold_usd": 49.99,
                      "financing_threshold_usd": 25,
                      "locked": false,
                      "message": "We refunded your payment. Sorry it didn't work out.",
                      "paypal_threshold_usd": 40
                    },
                    "restricted_payment_methods": [
                      "card_visa"
                    ],
                    "undated_pending_reason": "kyc_incomplete",
                    "withdrawal_schedule": {
                      "day": 1,
                      "frequency": "manual",
                      "next_payout_date": "next_payout_date"
                    }
                  },
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "platform_credits": [
                    {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  ],
                  "privacy_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "product_tax_code": {
                    "id": "ptc_xxxxxxxxxxxxxx",
                    "name": "Services",
                    "product_type": "services"
                  },
                  "published_reviews_count": 0,
                  "recommended_actions": [
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    }
                  ],
                  "reports": {
                    "direct_count": 0,
                    "total_count": 0
                  },
                  "require_2fa": false,
                  "required_actions": [
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "standard_payout"
                      ],
                      "cta": "https://whop.com/dashboard/biz_xxxxxxxxxxxxxx/balance/",
                      "cta_label": "Verify now",
                      "description": "Complete verification to withdraw your earnings.",
                      "icon_url": "https://whop.com/illustrations/orange/shield.svg",
                      "status": "required",
                      "title": "Complete your identity verification"
                    }
                  ],
                  "return_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "rewards": [
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "qualification_progress": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "status": "in_progress"
                    }
                  ],
                  "route": "jordan",
                  "send_customer_emails": false,
                  "shipping_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "show_joined_whops": true,
                  "show_reviews_dtc": true,
                  "show_user_directory": true,
                  "social_links": [
                    {
                      "id": "social_1",
                      "title": "@shinetimedetail",
                      "url": "https://instagram.com/shinetimedetail",
                      "website": "x"
                    }
                  ],
                  "statement_descriptor": "BUSINESS",
                  "status": "active",
                  "status_reason": "Suspended - Fraudulent activity",
                  "store_page_config": {
                    "accent_color": "ruby",
                    "layout": "featured",
                    "profile_variant": "personal",
                    "whop_affiliate_link": true
                  },
                  "target_audience": "Owners of new and enthusiast vehicles in Austin, TX",
                  "tax_collection_enabled_states": [
                    "AL"
                  ],
                  "tax_identifiers": [
                    {
                      "id": "txid_xxxxxxxxxxxxxx",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "DE123456789",
                      "validation": {
                        "reason": null,
                        "status": "unverified"
                      }
                    }
                  ],
                  "tax_remitted_by": "whop",
                  "tax_type": "inclusive",
                  "terms_of_service": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "three_ds_level": "mandate_challenge",
                  "title": "Shine Time Auto Detailing",
                  "total_earned_usd": 0,
                  "total_usd": "50.00",
                  "trading": {
                    "account_id": "account_id",
                    "hyperliquid": {
                      "address": "address",
                      "depositable": "depositable",
                      "margin_summary": {
                        "account_value": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "total_margin_used": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "total_position_notional": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "withdrawable": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        }
                      },
                      "positions": [
                        {
                          "entry_price": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "hyperliquid": {
                            "cumulative_funding": {
                              "all_time": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "since_change": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "since_open": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              }
                            },
                            "leverage": {
                              "type": "cross",
                              "value": 1
                            },
                            "liquidation_price": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "margin_used": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "return_on_equity": "return_on_equity"
                          },
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          }
                        }
                      ],
                      "websocket_subscriptions": [
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        }
                      ],
                      "websocket_url": "websocket_url"
                    },
                    "id": "id",
                    "object": "trading_account",
                    "provider": "hyperliquid",
                    "spot": {
                      "holdings": [
                        {
                          "average_entry_price": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "cost_basis": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "unrealized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "unrealized_pnl_percentage": null
                        }
                      ]
                    },
                    "user_id": "user_id"
                  },
                  "use_logo_as_opengraph_image_fallback": false,
                  "verification": {
                    "business": null,
                    "individual": null
                  },
                  "volume_l30d_usd": 0,
                  "volume_usd": 1.1,
                  "wallet": {
                    "address": "0xabc123",
                    "id": "cwal_xxxxxxxxxxxxxx",
                    "network": "solana"
                  },
                  "website": "https://shinetimedetail.com",
                  "whop_partner_enabled_at": "whop_partner_enabled_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Account(
            adsSpendUsd: Nullable<Double>.value(0),
            averageReviewRating: 0,
            balances: [
                AccountBalanceToken(
                    balance: "1500.0",
                    breakdown: AccountBalanceBreakdown(
                        available: "1500.0",
                        finishingSettlement: "0",
                        inTransit: "0",
                        pending: "0",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "0.0",
                                date: "2026-01-01"
                            )
                        ],
                        perps: "0",
                        reserve: "0"
                    ),
                    iconUrl: Nullable<String>.value("https://assets.whop.com/tokens/usdt.png"),
                    name: "Tether USD",
                    priceUsd: Nullable<Double>.value(1),
                    symbol: "USDT",
                    valueUsd: Nullable<String>.value("1500.00")
                )
            ],
            bannerImageUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            businessAddress: Nullable<[String: JSONValue]>.value([
                "city": JSONValue.string("Austin"), 
                "country": JSONValue.string("US"), 
                "line1": JSONValue.string("4180 Burnet Rd"), 
                "line2": JSONValue.string("Suite 2"), 
                "postal_code": JSONValue.string("78756"), 
                "state": JSONValue.string("TX")
            ]),
            businessName: Nullable<String>.value("Shine Time Auto Detailing, LLC"),
            businessType: Nullable<String>.value("services"),
            canTransferPendingBalanceToChildren: false,
            cancellationPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            capabilities: Nullable<AccountCapabilities>.value(AccountCapabilities(
                acceptBankPayments: AccountCapabilitiesAcceptBankPayments.active,
                acceptBnplPayments: AccountCapabilitiesAcceptBnplPayments.active,
                acceptCardPayments: AccountCapabilitiesAcceptCardPayments.active,
                acceptCardPresentPayments: AccountCapabilitiesAcceptCardPresentPayments.active,
                bankDeposit: AccountCapabilitiesBankDeposit.active,
                cardDeposit: AccountCapabilitiesCardDeposit.active,
                cardIssuing: AccountCapabilitiesCardIssuing.active,
                cryptoDeposit: AccountCapabilitiesCryptoDeposit.active,
                cryptoPayout: AccountCapabilitiesCryptoPayout.active,
                instantPayout: AccountCapabilitiesInstantPayout.active,
                runAds: AccountCapabilitiesRunAds.active,
                standardPayout: AccountCapabilitiesStandardPayout.active,
                transfer: AccountCapabilitiesTransfer.active
            )),
            cardPresentReadiness: Nullable<[AccountCardPresentReadiness]>.value([
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "AT"
                    ]
                )
            ]),
            cards: Nullable<AccountCards>.value(AccountCards(
                declineReason: Nullable<AccountCardsDeclineReason>.value(AccountCardsDeclineReason.compromisedIdentity),
                kind: Nullable<AccountCardsKind>.value(AccountCardsKind.individual),
                status: AccountCardsStatus.approved
            )),
            collectVatId: false,
            companyFormation: AccountCompanyFormation(
                documents: Optional([
                    AccountCompanyFormationDocument(
                        id: "file_xxxxxxxxxxxxxx",
                        name: "Articles of Organization",
                        type: "articles_of_organization",
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/audio/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                    )
                ]),
                einRegistered: Optional(false),
                legalName: Optional(Nullable<String>.value("Shine Time Auto Detailing, LLC")),
                signatures: Optional(AccountCompanyFormationSignatures(
                    form8821: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("2026-01-01T12:00:00.000Z"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("https://sign.doola.com/shine-time-auto-detailing/form8821")
                    )),
                    ss4: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("2026-01-01T12:00:00.000Z"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("https://sign.doola.com/shine-time-auto-detailing/form8821")
                    ))
                )),
                stateRegistered: Optional(true),
                status: Optional(AccountCompanyFormationStatus.draft)
            ),
            country: Nullable<String>.value("us"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customersL30D: Nullable<Int>.value(1),
            deletedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            description: Nullable<String>.value("Mobile ceramic coating, paint correction, and interior detailing across the Austin metro."),
            disputeFighterEnabled: false,
            disputeRate: Nullable<Double>.value(0),
            economicIntelligence: false,
            email: Nullable<String>.value("marcus@shinetime.example"),
            eula: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            externalId: Nullable<String>.value("connected_account_123"),
            financing: Nullable<AccountFinancing>.value(AccountFinancing(
                applicationId: "inrq_xxxxxxxxxxxxxx",
                status: AccountFinancingStatus.requiresCollection
            )),
            fundsReleaseAt: Nullable<String>.value("funds_release_at"),
            homePreferences: [
                AccountHomePreferencesItem.hideMemberCount
            ],
            id: "biz_xxxxxxxxxxxxxx",
            industryType: Nullable<String>.value("car_detailing"),
            invoicePrefix: Nullable<String>.value("INV"),
            level: Nullable<AccountLevel>.value(AccountLevel(
                accountLevel: 0,
                current: 0,
                points: 0,
                pointsBySource: OwnerLevelPoints(
                    actions: 0,
                    ads: 0,
                    cards: 0,
                    partners: 0,
                    trading: 0
                ),
                resetsAt: "2026-01-01T12:00:00.000Z"
            )),
            logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            merchantOfRecord: Nullable<AccountMerchantOfRecord>.value(AccountMerchantOfRecord.whop),
            metadata: [
                "external_id": JSONValue.string("connected_account_123")
            ],
            negativeBalanceLiability: Nullable<AccountNegativeBalanceLiability>.value(AccountNegativeBalanceLiability.whop),
            onboardingType: Nullable<AccountOnboardingType>.value(AccountOnboardingType.platform),
            opengraphImageUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            opengraphImageVariant: Nullable<AccountOpengraphImageVariant>.value(AccountOpengraphImageVariant.white),
            orchestrationEnabled: true,
            otherBusinessDescription: Nullable<String>.value("other_business_description"),
            otherIndustryDescription: Nullable<String>.value("other_industry_description"),
            owner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            parentAccount: Nullable<AccountParent>.value(AccountParent(
                fees: Optional([
                    "crypto_swap_markup": AccountParentFeesValue(
                        fixedFeeUsd: 0,
                        percentageFee: 3
                    ), 
                    "transfer_markup": AccountParentFeesValue(
                        fixedFeeUsd: 0,
                        percentageFee: 0
                    )
                ]),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-holdings",
                title: "Shine Time Holdings"
            )),
            partner: Optional(Nullable<AccountPartner>.value(AccountPartner(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                email: Nullable<String>.value("email"),
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                    id: "biz_xxxxxxxxxxxxxx",
                    title: "Shine Time Auto Detailing"
                )),
                username: "username",
                whopPartnerVerifiedAt: Nullable<String>.value("whop_partner_verified_at")
            ))),
            paymentControls: Nullable<AccountPaymentControls>.value(AccountPaymentControls(
                checkoutLimit: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl(
                    locked: false,
                    thresholdUsd: Nullable<Double>.value(500)
                ),
                disputeAlertFeeUsd: Nullable<Double>.value(29),
                disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                    enrolled: true,
                    status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
                )),
                enforce3Ds: false,
                financingDisabled: false,
                highRiskProcessingFeePercentage: 0,
                paymentMethodWarnings: [
                    [
                        "key": JSONValue.string("value")
                    ]
                ],
                pendingAutoTopupFeePercentage: 2,
                pendingBalanceDelayDays: 0,
                reserve: AccountReserveControl(
                    amount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    holdPeriodDays: 14,
                    percentage: Nullable<Double>.value(15),
                    setBy: AccountReserveControlSetBy.whop
                ),
                resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl(
                    cardThresholdUsd: Nullable<Double>.value(49.99),
                    financingThresholdUsd: Nullable<Double>.value(25),
                    locked: false,
                    message: Nullable<String>.value("We refunded your payment. Sorry it didn't work out."),
                    paypalThresholdUsd: Nullable<Double>.value(40)
                ),
                restrictedPaymentMethods: [
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa
                ],
                undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>.value(AccountPaymentControlsUndatedPendingReason.kycIncomplete),
                withdrawalSchedule: AccountWithdrawalScheduleControl(
                    day: Nullable<Int>.value(1),
                    frequency: AccountWithdrawalScheduleControlFrequency.manual,
                    nextPayoutDate: Nullable<String>.value("next_payout_date")
                )
            )),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            platformCredits: [
                Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            ],
            privacyPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            productTaxCode: Nullable<[String: JSONValue]>.value([
                "id": JSONValue.string("ptc_xxxxxxxxxxxxxx"), 
                "name": JSONValue.string("Services"), 
                "product_type": JSONValue.string("services")
            ]),
            publishedReviewsCount: 0,
            recommendedActions: Nullable<[AccountRecommendedAction]>.value([
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                )
            ]),
            reports: Optional(TeamReports(
                directCount: 0,
                totalCount: 0
            )),
            require2Fa: false,
            requiredActions: Nullable<[AccountRequiredAction]>.value([
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "standard_payout"
                    ],
                    cta: Nullable<String>.value("https://whop.com/dashboard/biz_xxxxxxxxxxxxxx/balance/"),
                    ctaLabel: "Verify now",
                    description: "Complete verification to withdraw your earnings.",
                    iconUrl: Nullable<String>.value("https://whop.com/illustrations/orange/shield.svg"),
                    status: AccountRequiredActionStatus.required,
                    title: "Complete your identity verification"
                )
            ]),
            returnPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            rewards: Optional([
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    qualificationProgress: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                )
            ]),
            route: "jordan",
            sendCustomerEmails: false,
            shippingPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            showJoinedWhops: true,
            showReviewsDtc: true,
            showUserDirectory: true,
            socialLinks: [
                AccountSocialLink(
                    id: "social_1",
                    title: Nullable<String>.value("@shinetimedetail"),
                    url: "https://instagram.com/shinetimedetail",
                    website: AccountSocialLinkWebsite.x
                )
            ],
            statementDescriptor: Nullable<String>.value("BUSINESS"),
            status: Nullable<String>.value("active"),
            statusReason: Nullable<String>.value("Suspended - Fraudulent activity"),
            storePageConfig: AccountStorePageConfig(
                accentColor: Nullable<AccountStorePageConfigAccentColor>.value(AccountStorePageConfigAccentColor.ruby),
                layout: Nullable<AccountStorePageConfigLayout>.value(AccountStorePageConfigLayout.featured),
                profileVariant: Nullable<AccountStorePageConfigProfileVariant>.value(AccountStorePageConfigProfileVariant.personal),
                whopAffiliateLink: true
            ),
            targetAudience: Nullable<String>.value("Owners of new and enthusiast vehicles in Austin, TX"),
            taxCollectionEnabledStates: [
                "AL"
            ],
            taxIdentifiers: [
                AccountTaxIdentifier(
                    id: "txid_xxxxxxxxxxxxxx",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "DE123456789",
                    validation: AccountTaxValidation(
                        reason: .null,
                        status: AccountTaxValidationStatus.unverified
                    )
                )
            ],
            taxRemittedBy: Nullable<AccountTaxRemittedBy>.value(AccountTaxRemittedBy.whop),
            taxType: Nullable<AccountTaxType>.value(AccountTaxType.inclusive),
            termsOfService: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            threeDsLevel: Nullable<AccountThreeDsLevel>.value(AccountThreeDsLevel.mandateChallenge),
            title: "Shine Time Auto Detailing",
            totalEarnedUsd: Nullable<Double>.value(0),
            totalUsd: Nullable<String>.value("50.00"),
            trading: Nullable<TradingAccount>.value(TradingAccount(
                accountId: Nullable<String>.value("account_id"),
                hyperliquid: Nullable<TradingHyperliquidAccount>.value(TradingHyperliquidAccount(
                    address: "address",
                    depositable: Nullable<String>.value("depositable"),
                    marginSummary: Nullable<TradingMarginSummary>.value(TradingMarginSummary(
                        accountValue: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        totalMarginUsed: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        totalPositionNotional: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        withdrawable: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        )
                    )),
                    positions: Nullable<[TradingPosition]>.value([
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            hyperliquid: Nullable<TradingHyperliquidPosition>.value(TradingHyperliquidPosition(
                                cumulativeFunding: TradingCumulativeFunding(
                                    allTime: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    sinceChange: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    sinceOpen: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    ))
                                ),
                                leverage: TradingPositionLeverage(
                                    type: TradingPositionLeverageType.cross,
                                    value: 1
                                ),
                                liquidationPrice: Nullable<Money>.value(Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                )),
                                marginUsed: Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                ),
                                returnOnEquity: "return_on_equity"
                            )),
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )
                        )
                    ]),
                    websocketSubscriptions: [
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        )
                    ],
                    websocketUrl: "websocket_url"
                )),
                id: "id",
                object: TradingAccountObject.tradingAccount,
                provider: TradingAccountProvider.hyperliquid,
                spot: Nullable<TradingSpotAccount>.value(TradingSpotAccount(
                    holdings: [
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            costBasis: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            unrealizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            unrealizedPnlPercentage: .null
                        )
                    ]
                )),
                userId: Nullable<String>.value("user_id")
            )),
            useLogoAsOpengraphImageFallback: false,
            verification: [
                "business": JSONValue.value, 
                "individual": JSONValue.value
            ],
            volumeL30DUsd: Nullable<Double>.value(0),
            volumeUsd: Nullable<Double>.value(1.1),
            wallet: Nullable<AccountWallet>.value(AccountWallet(
                address: "0xabc123",
                id: "cwal_xxxxxxxxxxxxxx",
                network: AccountWalletNetwork.solana
            )),
            website: Nullable<String>.value("https://shinetimedetail.com"),
            whopPartnerEnabledAt: Optional(Nullable<String>.value("whop_partner_enabled_at"))
        )
        let response = try await client.accounts.retrieve(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retrieve2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_spend_usd": 1.1,
                  "average_review_rating": 1.1,
                  "balances": [
                    {
                      "balance": "balance",
                      "breakdown": {
                        "available": "available",
                        "finishing_settlement": "finishing_settlement",
                        "in_transit": "in_transit",
                        "pending": "pending",
                        "pending_settlements": [
                          {
                            "amount": "amount",
                            "date": "date"
                          },
                          {
                            "amount": "amount",
                            "date": "date"
                          }
                        ],
                        "perps": "perps",
                        "reserve": "reserve"
                      },
                      "icon_url": "icon_url",
                      "name": "name",
                      "price_usd": 1.1,
                      "symbol": "symbol",
                      "value_usd": "value_usd"
                    },
                    {
                      "balance": "balance",
                      "breakdown": {
                        "available": "available",
                        "finishing_settlement": "finishing_settlement",
                        "in_transit": "in_transit",
                        "pending": "pending",
                        "pending_settlements": [
                          {
                            "amount": "amount",
                            "date": "date"
                          },
                          {
                            "amount": "amount",
                            "date": "date"
                          }
                        ],
                        "perps": "perps",
                        "reserve": "reserve"
                      },
                      "icon_url": "icon_url",
                      "name": "name",
                      "price_usd": 1.1,
                      "symbol": "symbol",
                      "value_usd": "value_usd"
                    }
                  ],
                  "banner_image_url": "banner_image_url",
                  "business_address": {
                    "business_address": {
                      "key": "value"
                    }
                  },
                  "business_name": "business_name",
                  "business_type": "business_type",
                  "can_transfer_pending_balance_to_children": true,
                  "cancellation_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "capabilities": {
                    "accept_bank_payments": "active",
                    "accept_bnpl_payments": "active",
                    "accept_card_payments": "active",
                    "accept_card_present_payments": "active",
                    "bank_deposit": "active",
                    "card_deposit": "active",
                    "card_issuing": "active",
                    "crypto_deposit": "active",
                    "crypto_payout": "active",
                    "instant_payout": "active",
                    "run_ads": "active",
                    "standard_payout": "active",
                    "transfer": "active"
                  },
                  "card_present_readiness": [
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "supported_countries",
                        "supported_countries"
                      ]
                    },
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "supported_countries",
                        "supported_countries"
                      ]
                    }
                  ],
                  "cards": {
                    "decline_reason": "compromised_identity",
                    "kind": "individual",
                    "status": "approved"
                  },
                  "collect_vat_id": true,
                  "company_formation": {
                    "documents": [
                      {
                        "id": "id",
                        "name": "name",
                        "type": "type",
                        "url": "url"
                      },
                      {
                        "id": "id",
                        "name": "name",
                        "type": "type",
                        "url": "url"
                      }
                    ],
                    "ein_registered": true,
                    "legal_name": "legal_name",
                    "signatures": {
                      "form8821": {
                        "expires_at": "expires_at",
                        "status": "pending",
                        "url": "url"
                      },
                      "ss4": {
                        "expires_at": "expires_at",
                        "status": "pending",
                        "url": "url"
                      }
                    },
                    "state_registered": true,
                    "status": "draft"
                  },
                  "country": "country",
                  "created_at": "created_at",
                  "customers_l30d": 1,
                  "deleted_at": "deleted_at",
                  "description": "description",
                  "dispute_fighter_enabled": true,
                  "dispute_rate": 1.1,
                  "economic_intelligence": true,
                  "email": "email",
                  "eula": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "external_id": "external_id",
                  "financing": {
                    "application_id": "application_id",
                    "status": "requires_collection"
                  },
                  "funds_release_at": "funds_release_at",
                  "home_preferences": [
                    "hide_member_count",
                    "hide_member_count"
                  ],
                  "id": "id",
                  "industry_type": "industry_type",
                  "invoice_prefix": "invoice_prefix",
                  "level": {
                    "account_level": 1,
                    "current": 1,
                    "points": 1,
                    "points_by_source": {
                      "actions": 1,
                      "ads": 1,
                      "cards": 1,
                      "partners": 1,
                      "trading": 1
                    },
                    "resets_at": "resets_at"
                  },
                  "logo_url": "logo_url",
                  "merchant_of_record": "whop",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "negative_balance_liability": "whop",
                  "onboarding_type": "platform",
                  "opengraph_image_url": "opengraph_image_url",
                  "opengraph_image_variant": "white",
                  "orchestration_enabled": true,
                  "other_business_description": "other_business_description",
                  "other_industry_description": "other_industry_description",
                  "owner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "parent_account": {
                    "fees": {
                      "fees": {
                        "fixed_fee_usd": 1.1,
                        "percentage_fee": 1.1
                      }
                    },
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "email": "email",
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "referring_account": {
                      "id": "id",
                      "title": "title"
                    },
                    "username": "username",
                    "whop_partner_verified_at": "whop_partner_verified_at"
                  },
                  "payment_controls": {
                    "checkout_limit": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "dispute_alert_auto_refund": {
                      "locked": true,
                      "threshold_usd": 1.1
                    },
                    "dispute_alert_fee_usd": 1.1,
                    "dispute_insurance": {
                      "enrolled": true,
                      "status": "calibrating"
                    },
                    "enforce_3ds": true,
                    "financing_disabled": true,
                    "high_risk_processing_fee_percentage": 1.1,
                    "payment_method_warnings": [
                      {
                        "payment_method_warnings": {
                          "key": "value"
                        }
                      },
                      {
                        "payment_method_warnings": {
                          "key": "value"
                        }
                      }
                    ],
                    "pending_auto_topup_fee_percentage": 1.1,
                    "pending_balance_delay_days": 1,
                    "reserve": {
                      "amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "hold_period_days": 1,
                      "percentage": 1.1,
                      "set_by": "whop"
                    },
                    "resolution_center_auto_refund": {
                      "card_threshold_usd": 1.1,
                      "financing_threshold_usd": 1.1,
                      "locked": true,
                      "message": "message",
                      "paypal_threshold_usd": 1.1
                    },
                    "restricted_payment_methods": [
                      "card_visa",
                      "card_visa"
                    ],
                    "undated_pending_reason": "kyc_incomplete",
                    "withdrawal_schedule": {
                      "day": 1,
                      "frequency": "manual",
                      "next_payout_date": "next_payout_date"
                    }
                  },
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "platform_credits": [
                    {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  ],
                  "privacy_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "product_tax_code": {
                    "product_tax_code": {
                      "key": "value"
                    }
                  },
                  "published_reviews_count": 1,
                  "recommended_actions": [
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    },
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    }
                  ],
                  "reports": {
                    "direct_count": 1,
                    "total_count": 1
                  },
                  "require_2fa": true,
                  "required_actions": [
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "status": "required",
                      "title": "title"
                    },
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "status": "required",
                      "title": "title"
                    }
                  ],
                  "return_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "rewards": [
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_progress": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "status": "in_progress"
                    },
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_progress": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "status": "in_progress"
                    }
                  ],
                  "route": "route",
                  "send_customer_emails": true,
                  "shipping_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "show_joined_whops": true,
                  "show_reviews_dtc": true,
                  "show_user_directory": true,
                  "social_links": [
                    {
                      "id": "id",
                      "title": "title",
                      "url": "url",
                      "website": "x"
                    },
                    {
                      "id": "id",
                      "title": "title",
                      "url": "url",
                      "website": "x"
                    }
                  ],
                  "statement_descriptor": "statement_descriptor",
                  "status": "status",
                  "status_reason": "status_reason",
                  "store_page_config": {
                    "accent_color": "ruby",
                    "layout": "featured",
                    "profile_variant": "personal",
                    "whop_affiliate_link": true
                  },
                  "target_audience": "target_audience",
                  "tax_collection_enabled_states": [
                    "tax_collection_enabled_states",
                    "tax_collection_enabled_states"
                  ],
                  "tax_identifiers": [
                    {
                      "id": "id",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "tax_id_value",
                      "validation": {
                        "reason": "invalid_format",
                        "status": "unverified"
                      }
                    },
                    {
                      "id": "id",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "tax_id_value",
                      "validation": {
                        "reason": "invalid_format",
                        "status": "unverified"
                      }
                    }
                  ],
                  "tax_remitted_by": "whop",
                  "tax_type": "inclusive",
                  "terms_of_service": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "three_ds_level": "mandate_challenge",
                  "title": "title",
                  "total_earned_usd": 1.1,
                  "total_usd": "total_usd",
                  "trading": {
                    "account_id": "account_id",
                    "hyperliquid": {
                      "address": "address",
                      "depositable": "depositable",
                      "margin_summary": {
                        "account_value": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "total_margin_used": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "total_position_notional": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "withdrawable": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        }
                      },
                      "positions": [
                        {
                          "entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "hyperliquid": null,
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        },
                        {
                          "entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "hyperliquid": null,
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        }
                      ],
                      "websocket_subscriptions": [
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        },
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        }
                      ],
                      "websocket_url": "websocket_url"
                    },
                    "id": "id",
                    "object": "trading_account",
                    "provider": "hyperliquid",
                    "spot": {
                      "holdings": [
                        {
                          "average_entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "cost_basis": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl_percentage": 1.1
                        },
                        {
                          "average_entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "cost_basis": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl_percentage": 1.1
                        }
                      ]
                    },
                    "user_id": "user_id"
                  },
                  "use_logo_as_opengraph_image_fallback": true,
                  "verification": {
                    "verification": {
                      "key": "value"
                    }
                  },
                  "volume_l30d_usd": 1.1,
                  "volume_usd": 1.1,
                  "wallet": {
                    "address": "address",
                    "id": "id",
                    "network": "solana"
                  },
                  "website": "website",
                  "whop_partner_enabled_at": "whop_partner_enabled_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Account(
            adsSpendUsd: Nullable<Double>.value(1.1),
            averageReviewRating: 1.1,
            balances: [
                AccountBalanceToken(
                    balance: "balance",
                    breakdown: AccountBalanceBreakdown(
                        available: "available",
                        finishingSettlement: "finishing_settlement",
                        inTransit: "in_transit",
                        pending: "pending",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            ),
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            )
                        ],
                        perps: "perps",
                        reserve: "reserve"
                    ),
                    iconUrl: Nullable<String>.value("icon_url"),
                    name: "name",
                    priceUsd: Nullable<Double>.value(1.1),
                    symbol: "symbol",
                    valueUsd: Nullable<String>.value("value_usd")
                ),
                AccountBalanceToken(
                    balance: "balance",
                    breakdown: AccountBalanceBreakdown(
                        available: "available",
                        finishingSettlement: "finishing_settlement",
                        inTransit: "in_transit",
                        pending: "pending",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            ),
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            )
                        ],
                        perps: "perps",
                        reserve: "reserve"
                    ),
                    iconUrl: Nullable<String>.value("icon_url"),
                    name: "name",
                    priceUsd: Nullable<Double>.value(1.1),
                    symbol: "symbol",
                    valueUsd: Nullable<String>.value("value_usd")
                )
            ],
            bannerImageUrl: Nullable<String>.value("banner_image_url"),
            businessAddress: Nullable<[String: JSONValue]>.value([
                "business_address": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            businessName: Nullable<String>.value("business_name"),
            businessType: Nullable<String>.value("business_type"),
            canTransferPendingBalanceToChildren: true,
            cancellationPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            capabilities: Nullable<AccountCapabilities>.value(AccountCapabilities(
                acceptBankPayments: AccountCapabilitiesAcceptBankPayments.active,
                acceptBnplPayments: AccountCapabilitiesAcceptBnplPayments.active,
                acceptCardPayments: AccountCapabilitiesAcceptCardPayments.active,
                acceptCardPresentPayments: AccountCapabilitiesAcceptCardPresentPayments.active,
                bankDeposit: AccountCapabilitiesBankDeposit.active,
                cardDeposit: AccountCapabilitiesCardDeposit.active,
                cardIssuing: AccountCapabilitiesCardIssuing.active,
                cryptoDeposit: AccountCapabilitiesCryptoDeposit.active,
                cryptoPayout: AccountCapabilitiesCryptoPayout.active,
                instantPayout: AccountCapabilitiesInstantPayout.active,
                runAds: AccountCapabilitiesRunAds.active,
                standardPayout: AccountCapabilitiesStandardPayout.active,
                transfer: AccountCapabilitiesTransfer.active
            )),
            cardPresentReadiness: Nullable<[AccountCardPresentReadiness]>.value([
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "supported_countries",
                        "supported_countries"
                    ]
                ),
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "supported_countries",
                        "supported_countries"
                    ]
                )
            ]),
            cards: Nullable<AccountCards>.value(AccountCards(
                declineReason: Nullable<AccountCardsDeclineReason>.value(AccountCardsDeclineReason.compromisedIdentity),
                kind: Nullable<AccountCardsKind>.value(AccountCardsKind.individual),
                status: AccountCardsStatus.approved
            )),
            collectVatId: true,
            companyFormation: AccountCompanyFormation(
                documents: Optional([
                    AccountCompanyFormationDocument(
                        id: "id",
                        name: "name",
                        type: "type",
                        url: "url"
                    ),
                    AccountCompanyFormationDocument(
                        id: "id",
                        name: "name",
                        type: "type",
                        url: "url"
                    )
                ]),
                einRegistered: Optional(true),
                legalName: Optional(Nullable<String>.value("legal_name")),
                signatures: Optional(AccountCompanyFormationSignatures(
                    form8821: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("expires_at"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("url")
                    )),
                    ss4: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("expires_at"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("url")
                    ))
                )),
                stateRegistered: Optional(true),
                status: Optional(AccountCompanyFormationStatus.draft)
            ),
            country: Nullable<String>.value("country"),
            createdAt: "created_at",
            customersL30D: Nullable<Int>.value(1),
            deletedAt: Nullable<String>.value("deleted_at"),
            description: Nullable<String>.value("description"),
            disputeFighterEnabled: true,
            disputeRate: Nullable<Double>.value(1.1),
            economicIntelligence: true,
            email: Nullable<String>.value("email"),
            eula: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            externalId: Nullable<String>.value("external_id"),
            financing: Nullable<AccountFinancing>.value(AccountFinancing(
                applicationId: "application_id",
                status: AccountFinancingStatus.requiresCollection
            )),
            fundsReleaseAt: Nullable<String>.value("funds_release_at"),
            homePreferences: [
                AccountHomePreferencesItem.hideMemberCount,
                AccountHomePreferencesItem.hideMemberCount
            ],
            id: "id",
            industryType: Nullable<String>.value("industry_type"),
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            level: Nullable<AccountLevel>.value(AccountLevel(
                accountLevel: 1,
                current: 1,
                points: 1,
                pointsBySource: OwnerLevelPoints(
                    actions: 1,
                    ads: 1,
                    cards: 1,
                    partners: 1,
                    trading: 1
                ),
                resetsAt: "resets_at"
            )),
            logoUrl: Nullable<String>.value("logo_url"),
            merchantOfRecord: Nullable<AccountMerchantOfRecord>.value(AccountMerchantOfRecord.whop),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            negativeBalanceLiability: Nullable<AccountNegativeBalanceLiability>.value(AccountNegativeBalanceLiability.whop),
            onboardingType: Nullable<AccountOnboardingType>.value(AccountOnboardingType.platform),
            opengraphImageUrl: Nullable<String>.value("opengraph_image_url"),
            opengraphImageVariant: Nullable<AccountOpengraphImageVariant>.value(AccountOpengraphImageVariant.white),
            orchestrationEnabled: true,
            otherBusinessDescription: Nullable<String>.value("other_business_description"),
            otherIndustryDescription: Nullable<String>.value("other_industry_description"),
            owner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            parentAccount: Nullable<AccountParent>.value(AccountParent(
                fees: Optional([
                    "fees": AccountParentFeesValue(
                        fixedFeeUsd: 1.1,
                        percentageFee: 1.1
                    )
                ]),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            partner: Optional(Nullable<AccountPartner>.value(AccountPartner(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                email: Nullable<String>.value("email"),
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                    id: "id",
                    title: "title"
                )),
                username: "username",
                whopPartnerVerifiedAt: Nullable<String>.value("whop_partner_verified_at")
            ))),
            paymentControls: Nullable<AccountPaymentControls>.value(AccountPaymentControls(
                checkoutLimit: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl(
                    locked: true,
                    thresholdUsd: Nullable<Double>.value(1.1)
                ),
                disputeAlertFeeUsd: Nullable<Double>.value(1.1),
                disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                    enrolled: true,
                    status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
                )),
                enforce3Ds: true,
                financingDisabled: true,
                highRiskProcessingFeePercentage: 1.1,
                paymentMethodWarnings: [
                    [
                        "payment_method_warnings": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    [
                        "payment_method_warnings": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                ],
                pendingAutoTopupFeePercentage: 1.1,
                pendingBalanceDelayDays: 1,
                reserve: AccountReserveControl(
                    amount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    holdPeriodDays: 1,
                    percentage: Nullable<Double>.value(1.1),
                    setBy: AccountReserveControlSetBy.whop
                ),
                resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl(
                    cardThresholdUsd: Nullable<Double>.value(1.1),
                    financingThresholdUsd: Nullable<Double>.value(1.1),
                    locked: true,
                    message: Nullable<String>.value("message"),
                    paypalThresholdUsd: Nullable<Double>.value(1.1)
                ),
                restrictedPaymentMethods: [
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa,
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa
                ],
                undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>.value(AccountPaymentControlsUndatedPendingReason.kycIncomplete),
                withdrawalSchedule: AccountWithdrawalScheduleControl(
                    day: Nullable<Int>.value(1),
                    frequency: AccountWithdrawalScheduleControlFrequency.manual,
                    nextPayoutDate: Nullable<String>.value("next_payout_date")
                )
            )),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            platformCredits: [
                Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            ],
            privacyPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            productTaxCode: Nullable<[String: JSONValue]>.value([
                "product_tax_code": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            publishedReviewsCount: 1,
            recommendedActions: Nullable<[AccountRecommendedAction]>.value([
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                ),
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                )
            ]),
            reports: Optional(TeamReports(
                directCount: 1,
                totalCount: 1
            )),
            require2Fa: true,
            requiredActions: Nullable<[AccountRequiredAction]>.value([
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: Nullable<String>.value("cta"),
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    status: AccountRequiredActionStatus.required,
                    title: "title"
                ),
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: Nullable<String>.value("cta"),
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    status: AccountRequiredActionStatus.required,
                    title: "title"
                )
            ]),
            returnPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            rewards: Optional([
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationProgress: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                ),
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationProgress: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                )
            ]),
            route: "route",
            sendCustomerEmails: true,
            shippingPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            showJoinedWhops: true,
            showReviewsDtc: true,
            showUserDirectory: true,
            socialLinks: [
                AccountSocialLink(
                    id: "id",
                    title: Nullable<String>.value("title"),
                    url: "url",
                    website: AccountSocialLinkWebsite.x
                ),
                AccountSocialLink(
                    id: "id",
                    title: Nullable<String>.value("title"),
                    url: "url",
                    website: AccountSocialLinkWebsite.x
                )
            ],
            statementDescriptor: Nullable<String>.value("statement_descriptor"),
            status: Nullable<String>.value("status"),
            statusReason: Nullable<String>.value("status_reason"),
            storePageConfig: AccountStorePageConfig(
                accentColor: Nullable<AccountStorePageConfigAccentColor>.value(AccountStorePageConfigAccentColor.ruby),
                layout: Nullable<AccountStorePageConfigLayout>.value(AccountStorePageConfigLayout.featured),
                profileVariant: Nullable<AccountStorePageConfigProfileVariant>.value(AccountStorePageConfigProfileVariant.personal),
                whopAffiliateLink: true
            ),
            targetAudience: Nullable<String>.value("target_audience"),
            taxCollectionEnabledStates: [
                "tax_collection_enabled_states",
                "tax_collection_enabled_states"
            ],
            taxIdentifiers: [
                AccountTaxIdentifier(
                    id: "id",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "tax_id_value",
                    validation: AccountTaxValidation(
                        reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                        status: AccountTaxValidationStatus.unverified
                    )
                ),
                AccountTaxIdentifier(
                    id: "id",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "tax_id_value",
                    validation: AccountTaxValidation(
                        reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                        status: AccountTaxValidationStatus.unverified
                    )
                )
            ],
            taxRemittedBy: Nullable<AccountTaxRemittedBy>.value(AccountTaxRemittedBy.whop),
            taxType: Nullable<AccountTaxType>.value(AccountTaxType.inclusive),
            termsOfService: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            threeDsLevel: Nullable<AccountThreeDsLevel>.value(AccountThreeDsLevel.mandateChallenge),
            title: "title",
            totalEarnedUsd: Nullable<Double>.value(1.1),
            totalUsd: Nullable<String>.value("total_usd"),
            trading: Nullable<TradingAccount>.value(TradingAccount(
                accountId: Nullable<String>.value("account_id"),
                hyperliquid: Nullable<TradingHyperliquidAccount>.value(TradingHyperliquidAccount(
                    address: "address",
                    depositable: Nullable<String>.value("depositable"),
                    marginSummary: Nullable<TradingMarginSummary>.value(TradingMarginSummary(
                        accountValue: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        totalMarginUsed: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        totalPositionNotional: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        withdrawable: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )
                    )),
                    positions: Nullable<[TradingPosition]>.value([
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            hyperliquid: .null,
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        ),
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            hyperliquid: .null,
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        )
                    ]),
                    websocketSubscriptions: [
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        ),
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        )
                    ],
                    websocketUrl: "websocket_url"
                )),
                id: "id",
                object: TradingAccountObject.tradingAccount,
                provider: TradingAccountProvider.hyperliquid,
                spot: Nullable<TradingSpotAccount>.value(TradingSpotAccount(
                    holdings: [
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            costBasis: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                        ),
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            costBasis: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                        )
                    ]
                )),
                userId: Nullable<String>.value("user_id")
            )),
            useLogoAsOpengraphImageFallback: true,
            verification: [
                "verification": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            volumeL30DUsd: Nullable<Double>.value(1.1),
            volumeUsd: Nullable<Double>.value(1.1),
            wallet: Nullable<AccountWallet>.value(AccountWallet(
                address: "address",
                id: "id",
                network: AccountWalletNetwork.solana
            )),
            website: Nullable<String>.value("website"),
            whopPartnerEnabledAt: Optional(Nullable<String>.value("whop_partner_enabled_at"))
        )
        let response = try await client.accounts.retrieve(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func delete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "deleted": true,
                  "id": "biz_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeleteAccountsResponse(
            deleted: true,
            id: "biz_xxxxxxxxxxxxxx"
        )
        let response = try await client.accounts.delete(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func delete2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "deleted": true,
                  "id": "id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeleteAccountsResponse(
            deleted: true,
            id: "id"
        )
        let response = try await client.accounts.delete(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_spend_usd": 0,
                  "average_review_rating": 0,
                  "balances": [
                    {
                      "balance": "1500.0",
                      "breakdown": {
                        "available": "1500.0",
                        "finishing_settlement": "0",
                        "in_transit": "0",
                        "pending": "0",
                        "pending_settlements": [
                          {
                            "amount": "0.0",
                            "date": "2026-01-01"
                          }
                        ],
                        "perps": "0",
                        "reserve": "0"
                      },
                      "icon_url": "https://assets.whop.com/tokens/usdt.png",
                      "name": "Tether USD",
                      "price_usd": 1,
                      "symbol": "USDT",
                      "value_usd": "1500.00"
                    }
                  ],
                  "banner_image_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "business_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "4180 Burnet Rd",
                    "line2": "Suite 2",
                    "postal_code": "78756",
                    "state": "TX"
                  },
                  "business_name": "Shine Time Auto Detailing, LLC",
                  "business_type": "services",
                  "can_transfer_pending_balance_to_children": false,
                  "cancellation_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "capabilities": {
                    "accept_bank_payments": "active",
                    "accept_bnpl_payments": "active",
                    "accept_card_payments": "active",
                    "accept_card_present_payments": "active",
                    "bank_deposit": "active",
                    "card_deposit": "active",
                    "card_issuing": "active",
                    "crypto_deposit": "active",
                    "crypto_payout": "active",
                    "instant_payout": "active",
                    "run_ads": "active",
                    "standard_payout": "active",
                    "transfer": "active"
                  },
                  "card_present_readiness": [
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "AT"
                      ]
                    }
                  ],
                  "cards": {
                    "decline_reason": "compromised_identity",
                    "kind": "individual",
                    "status": "approved"
                  },
                  "collect_vat_id": false,
                  "company_formation": {
                    "documents": [
                      {
                        "id": "file_xxxxxxxxxxxxxx",
                        "name": "Articles of Organization",
                        "type": "articles_of_organization",
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/audio/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                      }
                    ],
                    "ein_registered": false,
                    "legal_name": "Shine Time Auto Detailing, LLC",
                    "signatures": {
                      "form8821": {
                        "expires_at": "2026-01-01T12:00:00.000Z",
                        "status": "pending",
                        "url": "https://sign.doola.com/shine-time-auto-detailing/form8821"
                      },
                      "ss4": {
                        "expires_at": "2026-01-01T12:00:00.000Z",
                        "status": "pending",
                        "url": "https://sign.doola.com/shine-time-auto-detailing/form8821"
                      }
                    },
                    "state_registered": true,
                    "status": "draft"
                  },
                  "country": "us",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customers_l30d": 1,
                  "deleted_at": "2026-01-01T12:00:00.000Z",
                  "description": "Mobile ceramic coating, paint correction, and interior detailing across the Austin metro.",
                  "dispute_fighter_enabled": false,
                  "dispute_rate": 0,
                  "economic_intelligence": false,
                  "email": "marcus@shinetime.example",
                  "eula": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "external_id": "connected_account_123",
                  "financing": {
                    "application_id": "inrq_xxxxxxxxxxxxxx",
                    "status": "requires_collection"
                  },
                  "funds_release_at": "funds_release_at",
                  "home_preferences": [
                    "hide_member_count"
                  ],
                  "id": "biz_xxxxxxxxxxxxxx",
                  "industry_type": "car_detailing",
                  "invoice_prefix": "INV",
                  "level": {
                    "account_level": 0,
                    "current": 0,
                    "points": 0,
                    "points_by_source": {
                      "actions": 0,
                      "ads": 0,
                      "cards": 0,
                      "partners": 0,
                      "trading": 0
                    },
                    "resets_at": "2026-01-01T12:00:00.000Z"
                  },
                  "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "merchant_of_record": "whop",
                  "metadata": {
                    "external_id": "connected_account_123"
                  },
                  "negative_balance_liability": "whop",
                  "onboarding_type": "platform",
                  "opengraph_image_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "opengraph_image_variant": "white",
                  "orchestration_enabled": true,
                  "other_business_description": "other_business_description",
                  "other_industry_description": "other_industry_description",
                  "owner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "parent_account": {
                    "fees": {
                      "crypto_swap_markup": {
                        "fixed_fee_usd": 0,
                        "percentage_fee": 3
                      },
                      "transfer_markup": {
                        "fixed_fee_usd": 0,
                        "percentage_fee": 0
                      }
                    },
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-holdings",
                    "title": "Shine Time Holdings"
                  },
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "email": "email",
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "referring_account": {
                      "id": "biz_xxxxxxxxxxxxxx",
                      "title": "Shine Time Auto Detailing"
                    },
                    "username": "username",
                    "whop_partner_verified_at": "whop_partner_verified_at"
                  },
                  "payment_controls": {
                    "checkout_limit": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "dispute_alert_auto_refund": {
                      "locked": false,
                      "threshold_usd": 500
                    },
                    "dispute_alert_fee_usd": 29,
                    "dispute_insurance": {
                      "enrolled": true,
                      "status": "calibrating"
                    },
                    "enforce_3ds": false,
                    "financing_disabled": false,
                    "high_risk_processing_fee_percentage": 0,
                    "payment_method_warnings": [
                      {
                        "key": "value"
                      }
                    ],
                    "pending_auto_topup_fee_percentage": 2,
                    "pending_balance_delay_days": 0,
                    "reserve": {
                      "amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "hold_period_days": 14,
                      "percentage": 15,
                      "set_by": "whop"
                    },
                    "resolution_center_auto_refund": {
                      "card_threshold_usd": 49.99,
                      "financing_threshold_usd": 25,
                      "locked": false,
                      "message": "We refunded your payment. Sorry it didn't work out.",
                      "paypal_threshold_usd": 40
                    },
                    "restricted_payment_methods": [
                      "card_visa"
                    ],
                    "undated_pending_reason": "kyc_incomplete",
                    "withdrawal_schedule": {
                      "day": 1,
                      "frequency": "manual",
                      "next_payout_date": "next_payout_date"
                    }
                  },
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "platform_credits": [
                    {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  ],
                  "privacy_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "product_tax_code": {
                    "id": "ptc_xxxxxxxxxxxxxx",
                    "name": "Services",
                    "product_type": "services"
                  },
                  "published_reviews_count": 0,
                  "recommended_actions": [
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    }
                  ],
                  "reports": {
                    "direct_count": 0,
                    "total_count": 0
                  },
                  "require_2fa": false,
                  "required_actions": [
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "standard_payout"
                      ],
                      "cta": "https://whop.com/dashboard/biz_xxxxxxxxxxxxxx/balance/",
                      "cta_label": "Verify now",
                      "description": "Complete verification to withdraw your earnings.",
                      "icon_url": "https://whop.com/illustrations/orange/shield.svg",
                      "status": "required",
                      "title": "Complete your identity verification"
                    }
                  ],
                  "return_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "rewards": [
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "qualification_progress": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "status": "in_progress"
                    }
                  ],
                  "route": "jordan",
                  "send_customer_emails": false,
                  "shipping_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "show_joined_whops": true,
                  "show_reviews_dtc": true,
                  "show_user_directory": true,
                  "social_links": [
                    {
                      "id": "social_1",
                      "title": "@shinetimedetail",
                      "url": "https://instagram.com/shinetimedetail",
                      "website": "x"
                    }
                  ],
                  "statement_descriptor": "BUSINESS",
                  "status": "active",
                  "status_reason": "Suspended - Fraudulent activity",
                  "store_page_config": {
                    "accent_color": "ruby",
                    "layout": "featured",
                    "profile_variant": "personal",
                    "whop_affiliate_link": true
                  },
                  "target_audience": "Owners of new and enthusiast vehicles in Austin, TX",
                  "tax_collection_enabled_states": [
                    "AL"
                  ],
                  "tax_identifiers": [
                    {
                      "id": "txid_xxxxxxxxxxxxxx",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "DE123456789",
                      "validation": {
                        "reason": null,
                        "status": "unverified"
                      }
                    }
                  ],
                  "tax_remitted_by": "whop",
                  "tax_type": "inclusive",
                  "terms_of_service": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "three_ds_level": "mandate_challenge",
                  "title": "Shine Time Auto Detailing",
                  "total_earned_usd": 0,
                  "total_usd": "50.00",
                  "trading": {
                    "account_id": "account_id",
                    "hyperliquid": {
                      "address": "address",
                      "depositable": "depositable",
                      "margin_summary": {
                        "account_value": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "total_margin_used": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "total_position_notional": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "withdrawable": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        }
                      },
                      "positions": [
                        {
                          "entry_price": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "hyperliquid": {
                            "cumulative_funding": {
                              "all_time": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "since_change": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "since_open": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              }
                            },
                            "leverage": {
                              "type": "cross",
                              "value": 1
                            },
                            "liquidation_price": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "margin_used": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "return_on_equity": "return_on_equity"
                          },
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          }
                        }
                      ],
                      "websocket_subscriptions": [
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        }
                      ],
                      "websocket_url": "websocket_url"
                    },
                    "id": "id",
                    "object": "trading_account",
                    "provider": "hyperliquid",
                    "spot": {
                      "holdings": [
                        {
                          "average_entry_price": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "cost_basis": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "unrealized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "unrealized_pnl_percentage": null
                        }
                      ]
                    },
                    "user_id": "user_id"
                  },
                  "use_logo_as_opengraph_image_fallback": false,
                  "verification": {
                    "business": null,
                    "individual": null
                  },
                  "volume_l30d_usd": 0,
                  "volume_usd": 1.1,
                  "wallet": {
                    "address": "0xabc123",
                    "id": "cwal_xxxxxxxxxxxxxx",
                    "network": "solana"
                  },
                  "website": "https://shinetimedetail.com",
                  "whop_partner_enabled_at": "whop_partner_enabled_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Account(
            adsSpendUsd: Nullable<Double>.value(0),
            averageReviewRating: 0,
            balances: [
                AccountBalanceToken(
                    balance: "1500.0",
                    breakdown: AccountBalanceBreakdown(
                        available: "1500.0",
                        finishingSettlement: "0",
                        inTransit: "0",
                        pending: "0",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "0.0",
                                date: "2026-01-01"
                            )
                        ],
                        perps: "0",
                        reserve: "0"
                    ),
                    iconUrl: Nullable<String>.value("https://assets.whop.com/tokens/usdt.png"),
                    name: "Tether USD",
                    priceUsd: Nullable<Double>.value(1),
                    symbol: "USDT",
                    valueUsd: Nullable<String>.value("1500.00")
                )
            ],
            bannerImageUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            businessAddress: Nullable<[String: JSONValue]>.value([
                "city": JSONValue.string("Austin"), 
                "country": JSONValue.string("US"), 
                "line1": JSONValue.string("4180 Burnet Rd"), 
                "line2": JSONValue.string("Suite 2"), 
                "postal_code": JSONValue.string("78756"), 
                "state": JSONValue.string("TX")
            ]),
            businessName: Nullable<String>.value("Shine Time Auto Detailing, LLC"),
            businessType: Nullable<String>.value("services"),
            canTransferPendingBalanceToChildren: false,
            cancellationPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            capabilities: Nullable<AccountCapabilities>.value(AccountCapabilities(
                acceptBankPayments: AccountCapabilitiesAcceptBankPayments.active,
                acceptBnplPayments: AccountCapabilitiesAcceptBnplPayments.active,
                acceptCardPayments: AccountCapabilitiesAcceptCardPayments.active,
                acceptCardPresentPayments: AccountCapabilitiesAcceptCardPresentPayments.active,
                bankDeposit: AccountCapabilitiesBankDeposit.active,
                cardDeposit: AccountCapabilitiesCardDeposit.active,
                cardIssuing: AccountCapabilitiesCardIssuing.active,
                cryptoDeposit: AccountCapabilitiesCryptoDeposit.active,
                cryptoPayout: AccountCapabilitiesCryptoPayout.active,
                instantPayout: AccountCapabilitiesInstantPayout.active,
                runAds: AccountCapabilitiesRunAds.active,
                standardPayout: AccountCapabilitiesStandardPayout.active,
                transfer: AccountCapabilitiesTransfer.active
            )),
            cardPresentReadiness: Nullable<[AccountCardPresentReadiness]>.value([
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "AT"
                    ]
                )
            ]),
            cards: Nullable<AccountCards>.value(AccountCards(
                declineReason: Nullable<AccountCardsDeclineReason>.value(AccountCardsDeclineReason.compromisedIdentity),
                kind: Nullable<AccountCardsKind>.value(AccountCardsKind.individual),
                status: AccountCardsStatus.approved
            )),
            collectVatId: false,
            companyFormation: AccountCompanyFormation(
                documents: Optional([
                    AccountCompanyFormationDocument(
                        id: "file_xxxxxxxxxxxxxx",
                        name: "Articles of Organization",
                        type: "articles_of_organization",
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/audio/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                    )
                ]),
                einRegistered: Optional(false),
                legalName: Optional(Nullable<String>.value("Shine Time Auto Detailing, LLC")),
                signatures: Optional(AccountCompanyFormationSignatures(
                    form8821: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("2026-01-01T12:00:00.000Z"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("https://sign.doola.com/shine-time-auto-detailing/form8821")
                    )),
                    ss4: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("2026-01-01T12:00:00.000Z"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("https://sign.doola.com/shine-time-auto-detailing/form8821")
                    ))
                )),
                stateRegistered: Optional(true),
                status: Optional(AccountCompanyFormationStatus.draft)
            ),
            country: Nullable<String>.value("us"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customersL30D: Nullable<Int>.value(1),
            deletedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            description: Nullable<String>.value("Mobile ceramic coating, paint correction, and interior detailing across the Austin metro."),
            disputeFighterEnabled: false,
            disputeRate: Nullable<Double>.value(0),
            economicIntelligence: false,
            email: Nullable<String>.value("marcus@shinetime.example"),
            eula: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            externalId: Nullable<String>.value("connected_account_123"),
            financing: Nullable<AccountFinancing>.value(AccountFinancing(
                applicationId: "inrq_xxxxxxxxxxxxxx",
                status: AccountFinancingStatus.requiresCollection
            )),
            fundsReleaseAt: Nullable<String>.value("funds_release_at"),
            homePreferences: [
                AccountHomePreferencesItem.hideMemberCount
            ],
            id: "biz_xxxxxxxxxxxxxx",
            industryType: Nullable<String>.value("car_detailing"),
            invoicePrefix: Nullable<String>.value("INV"),
            level: Nullable<AccountLevel>.value(AccountLevel(
                accountLevel: 0,
                current: 0,
                points: 0,
                pointsBySource: OwnerLevelPoints(
                    actions: 0,
                    ads: 0,
                    cards: 0,
                    partners: 0,
                    trading: 0
                ),
                resetsAt: "2026-01-01T12:00:00.000Z"
            )),
            logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            merchantOfRecord: Nullable<AccountMerchantOfRecord>.value(AccountMerchantOfRecord.whop),
            metadata: [
                "external_id": JSONValue.string("connected_account_123")
            ],
            negativeBalanceLiability: Nullable<AccountNegativeBalanceLiability>.value(AccountNegativeBalanceLiability.whop),
            onboardingType: Nullable<AccountOnboardingType>.value(AccountOnboardingType.platform),
            opengraphImageUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            opengraphImageVariant: Nullable<AccountOpengraphImageVariant>.value(AccountOpengraphImageVariant.white),
            orchestrationEnabled: true,
            otherBusinessDescription: Nullable<String>.value("other_business_description"),
            otherIndustryDescription: Nullable<String>.value("other_industry_description"),
            owner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            parentAccount: Nullable<AccountParent>.value(AccountParent(
                fees: Optional([
                    "crypto_swap_markup": AccountParentFeesValue(
                        fixedFeeUsd: 0,
                        percentageFee: 3
                    ), 
                    "transfer_markup": AccountParentFeesValue(
                        fixedFeeUsd: 0,
                        percentageFee: 0
                    )
                ]),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-holdings",
                title: "Shine Time Holdings"
            )),
            partner: Optional(Nullable<AccountPartner>.value(AccountPartner(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                email: Nullable<String>.value("email"),
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                    id: "biz_xxxxxxxxxxxxxx",
                    title: "Shine Time Auto Detailing"
                )),
                username: "username",
                whopPartnerVerifiedAt: Nullable<String>.value("whop_partner_verified_at")
            ))),
            paymentControls: Nullable<AccountPaymentControls>.value(AccountPaymentControls(
                checkoutLimit: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl(
                    locked: false,
                    thresholdUsd: Nullable<Double>.value(500)
                ),
                disputeAlertFeeUsd: Nullable<Double>.value(29),
                disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                    enrolled: true,
                    status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
                )),
                enforce3Ds: false,
                financingDisabled: false,
                highRiskProcessingFeePercentage: 0,
                paymentMethodWarnings: [
                    [
                        "key": JSONValue.string("value")
                    ]
                ],
                pendingAutoTopupFeePercentage: 2,
                pendingBalanceDelayDays: 0,
                reserve: AccountReserveControl(
                    amount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    holdPeriodDays: 14,
                    percentage: Nullable<Double>.value(15),
                    setBy: AccountReserveControlSetBy.whop
                ),
                resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl(
                    cardThresholdUsd: Nullable<Double>.value(49.99),
                    financingThresholdUsd: Nullable<Double>.value(25),
                    locked: false,
                    message: Nullable<String>.value("We refunded your payment. Sorry it didn't work out."),
                    paypalThresholdUsd: Nullable<Double>.value(40)
                ),
                restrictedPaymentMethods: [
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa
                ],
                undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>.value(AccountPaymentControlsUndatedPendingReason.kycIncomplete),
                withdrawalSchedule: AccountWithdrawalScheduleControl(
                    day: Nullable<Int>.value(1),
                    frequency: AccountWithdrawalScheduleControlFrequency.manual,
                    nextPayoutDate: Nullable<String>.value("next_payout_date")
                )
            )),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            platformCredits: [
                Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            ],
            privacyPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            productTaxCode: Nullable<[String: JSONValue]>.value([
                "id": JSONValue.string("ptc_xxxxxxxxxxxxxx"), 
                "name": JSONValue.string("Services"), 
                "product_type": JSONValue.string("services")
            ]),
            publishedReviewsCount: 0,
            recommendedActions: Nullable<[AccountRecommendedAction]>.value([
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                )
            ]),
            reports: Optional(TeamReports(
                directCount: 0,
                totalCount: 0
            )),
            require2Fa: false,
            requiredActions: Nullable<[AccountRequiredAction]>.value([
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "standard_payout"
                    ],
                    cta: Nullable<String>.value("https://whop.com/dashboard/biz_xxxxxxxxxxxxxx/balance/"),
                    ctaLabel: "Verify now",
                    description: "Complete verification to withdraw your earnings.",
                    iconUrl: Nullable<String>.value("https://whop.com/illustrations/orange/shield.svg"),
                    status: AccountRequiredActionStatus.required,
                    title: "Complete your identity verification"
                )
            ]),
            returnPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            rewards: Optional([
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    qualificationProgress: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                )
            ]),
            route: "jordan",
            sendCustomerEmails: false,
            shippingPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            showJoinedWhops: true,
            showReviewsDtc: true,
            showUserDirectory: true,
            socialLinks: [
                AccountSocialLink(
                    id: "social_1",
                    title: Nullable<String>.value("@shinetimedetail"),
                    url: "https://instagram.com/shinetimedetail",
                    website: AccountSocialLinkWebsite.x
                )
            ],
            statementDescriptor: Nullable<String>.value("BUSINESS"),
            status: Nullable<String>.value("active"),
            statusReason: Nullable<String>.value("Suspended - Fraudulent activity"),
            storePageConfig: AccountStorePageConfig(
                accentColor: Nullable<AccountStorePageConfigAccentColor>.value(AccountStorePageConfigAccentColor.ruby),
                layout: Nullable<AccountStorePageConfigLayout>.value(AccountStorePageConfigLayout.featured),
                profileVariant: Nullable<AccountStorePageConfigProfileVariant>.value(AccountStorePageConfigProfileVariant.personal),
                whopAffiliateLink: true
            ),
            targetAudience: Nullable<String>.value("Owners of new and enthusiast vehicles in Austin, TX"),
            taxCollectionEnabledStates: [
                "AL"
            ],
            taxIdentifiers: [
                AccountTaxIdentifier(
                    id: "txid_xxxxxxxxxxxxxx",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "DE123456789",
                    validation: AccountTaxValidation(
                        reason: .null,
                        status: AccountTaxValidationStatus.unverified
                    )
                )
            ],
            taxRemittedBy: Nullable<AccountTaxRemittedBy>.value(AccountTaxRemittedBy.whop),
            taxType: Nullable<AccountTaxType>.value(AccountTaxType.inclusive),
            termsOfService: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            threeDsLevel: Nullable<AccountThreeDsLevel>.value(AccountThreeDsLevel.mandateChallenge),
            title: "Shine Time Auto Detailing",
            totalEarnedUsd: Nullable<Double>.value(0),
            totalUsd: Nullable<String>.value("50.00"),
            trading: Nullable<TradingAccount>.value(TradingAccount(
                accountId: Nullable<String>.value("account_id"),
                hyperliquid: Nullable<TradingHyperliquidAccount>.value(TradingHyperliquidAccount(
                    address: "address",
                    depositable: Nullable<String>.value("depositable"),
                    marginSummary: Nullable<TradingMarginSummary>.value(TradingMarginSummary(
                        accountValue: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        totalMarginUsed: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        totalPositionNotional: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        withdrawable: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        )
                    )),
                    positions: Nullable<[TradingPosition]>.value([
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            hyperliquid: Nullable<TradingHyperliquidPosition>.value(TradingHyperliquidPosition(
                                cumulativeFunding: TradingCumulativeFunding(
                                    allTime: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    sinceChange: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    sinceOpen: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    ))
                                ),
                                leverage: TradingPositionLeverage(
                                    type: TradingPositionLeverageType.cross,
                                    value: 1
                                ),
                                liquidationPrice: Nullable<Money>.value(Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                )),
                                marginUsed: Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                ),
                                returnOnEquity: "return_on_equity"
                            )),
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )
                        )
                    ]),
                    websocketSubscriptions: [
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        )
                    ],
                    websocketUrl: "websocket_url"
                )),
                id: "id",
                object: TradingAccountObject.tradingAccount,
                provider: TradingAccountProvider.hyperliquid,
                spot: Nullable<TradingSpotAccount>.value(TradingSpotAccount(
                    holdings: [
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            costBasis: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            unrealizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            unrealizedPnlPercentage: .null
                        )
                    ]
                )),
                userId: Nullable<String>.value("user_id")
            )),
            useLogoAsOpengraphImageFallback: false,
            verification: [
                "business": JSONValue.value, 
                "individual": JSONValue.value
            ],
            volumeL30DUsd: Nullable<Double>.value(0),
            volumeUsd: Nullable<Double>.value(1.1),
            wallet: Nullable<AccountWallet>.value(AccountWallet(
                address: "0xabc123",
                id: "cwal_xxxxxxxxxxxxxx",
                network: AccountWalletNetwork.solana
            )),
            website: Nullable<String>.value("https://shinetimedetail.com"),
            whopPartnerEnabledAt: Optional(Nullable<String>.value("whop_partner_enabled_at"))
        )
        let response = try await client.accounts.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_spend_usd": 1.1,
                  "average_review_rating": 1.1,
                  "balances": [
                    {
                      "balance": "balance",
                      "breakdown": {
                        "available": "available",
                        "finishing_settlement": "finishing_settlement",
                        "in_transit": "in_transit",
                        "pending": "pending",
                        "pending_settlements": [
                          {
                            "amount": "amount",
                            "date": "date"
                          },
                          {
                            "amount": "amount",
                            "date": "date"
                          }
                        ],
                        "perps": "perps",
                        "reserve": "reserve"
                      },
                      "icon_url": "icon_url",
                      "name": "name",
                      "price_usd": 1.1,
                      "symbol": "symbol",
                      "value_usd": "value_usd"
                    },
                    {
                      "balance": "balance",
                      "breakdown": {
                        "available": "available",
                        "finishing_settlement": "finishing_settlement",
                        "in_transit": "in_transit",
                        "pending": "pending",
                        "pending_settlements": [
                          {
                            "amount": "amount",
                            "date": "date"
                          },
                          {
                            "amount": "amount",
                            "date": "date"
                          }
                        ],
                        "perps": "perps",
                        "reserve": "reserve"
                      },
                      "icon_url": "icon_url",
                      "name": "name",
                      "price_usd": 1.1,
                      "symbol": "symbol",
                      "value_usd": "value_usd"
                    }
                  ],
                  "banner_image_url": "banner_image_url",
                  "business_address": {
                    "business_address": {
                      "key": "value"
                    }
                  },
                  "business_name": "business_name",
                  "business_type": "business_type",
                  "can_transfer_pending_balance_to_children": true,
                  "cancellation_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "capabilities": {
                    "accept_bank_payments": "active",
                    "accept_bnpl_payments": "active",
                    "accept_card_payments": "active",
                    "accept_card_present_payments": "active",
                    "bank_deposit": "active",
                    "card_deposit": "active",
                    "card_issuing": "active",
                    "crypto_deposit": "active",
                    "crypto_payout": "active",
                    "instant_payout": "active",
                    "run_ads": "active",
                    "standard_payout": "active",
                    "transfer": "active"
                  },
                  "card_present_readiness": [
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "supported_countries",
                        "supported_countries"
                      ]
                    },
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "supported_countries",
                        "supported_countries"
                      ]
                    }
                  ],
                  "cards": {
                    "decline_reason": "compromised_identity",
                    "kind": "individual",
                    "status": "approved"
                  },
                  "collect_vat_id": true,
                  "company_formation": {
                    "documents": [
                      {
                        "id": "id",
                        "name": "name",
                        "type": "type",
                        "url": "url"
                      },
                      {
                        "id": "id",
                        "name": "name",
                        "type": "type",
                        "url": "url"
                      }
                    ],
                    "ein_registered": true,
                    "legal_name": "legal_name",
                    "signatures": {
                      "form8821": {
                        "expires_at": "expires_at",
                        "status": "pending",
                        "url": "url"
                      },
                      "ss4": {
                        "expires_at": "expires_at",
                        "status": "pending",
                        "url": "url"
                      }
                    },
                    "state_registered": true,
                    "status": "draft"
                  },
                  "country": "country",
                  "created_at": "created_at",
                  "customers_l30d": 1,
                  "deleted_at": "deleted_at",
                  "description": "description",
                  "dispute_fighter_enabled": true,
                  "dispute_rate": 1.1,
                  "economic_intelligence": true,
                  "email": "email",
                  "eula": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "external_id": "external_id",
                  "financing": {
                    "application_id": "application_id",
                    "status": "requires_collection"
                  },
                  "funds_release_at": "funds_release_at",
                  "home_preferences": [
                    "hide_member_count",
                    "hide_member_count"
                  ],
                  "id": "id",
                  "industry_type": "industry_type",
                  "invoice_prefix": "invoice_prefix",
                  "level": {
                    "account_level": 1,
                    "current": 1,
                    "points": 1,
                    "points_by_source": {
                      "actions": 1,
                      "ads": 1,
                      "cards": 1,
                      "partners": 1,
                      "trading": 1
                    },
                    "resets_at": "resets_at"
                  },
                  "logo_url": "logo_url",
                  "merchant_of_record": "whop",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "negative_balance_liability": "whop",
                  "onboarding_type": "platform",
                  "opengraph_image_url": "opengraph_image_url",
                  "opengraph_image_variant": "white",
                  "orchestration_enabled": true,
                  "other_business_description": "other_business_description",
                  "other_industry_description": "other_industry_description",
                  "owner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "parent_account": {
                    "fees": {
                      "fees": {
                        "fixed_fee_usd": 1.1,
                        "percentage_fee": 1.1
                      }
                    },
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "email": "email",
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "referring_account": {
                      "id": "id",
                      "title": "title"
                    },
                    "username": "username",
                    "whop_partner_verified_at": "whop_partner_verified_at"
                  },
                  "payment_controls": {
                    "checkout_limit": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "dispute_alert_auto_refund": {
                      "locked": true,
                      "threshold_usd": 1.1
                    },
                    "dispute_alert_fee_usd": 1.1,
                    "dispute_insurance": {
                      "enrolled": true,
                      "status": "calibrating"
                    },
                    "enforce_3ds": true,
                    "financing_disabled": true,
                    "high_risk_processing_fee_percentage": 1.1,
                    "payment_method_warnings": [
                      {
                        "payment_method_warnings": {
                          "key": "value"
                        }
                      },
                      {
                        "payment_method_warnings": {
                          "key": "value"
                        }
                      }
                    ],
                    "pending_auto_topup_fee_percentage": 1.1,
                    "pending_balance_delay_days": 1,
                    "reserve": {
                      "amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "hold_period_days": 1,
                      "percentage": 1.1,
                      "set_by": "whop"
                    },
                    "resolution_center_auto_refund": {
                      "card_threshold_usd": 1.1,
                      "financing_threshold_usd": 1.1,
                      "locked": true,
                      "message": "message",
                      "paypal_threshold_usd": 1.1
                    },
                    "restricted_payment_methods": [
                      "card_visa",
                      "card_visa"
                    ],
                    "undated_pending_reason": "kyc_incomplete",
                    "withdrawal_schedule": {
                      "day": 1,
                      "frequency": "manual",
                      "next_payout_date": "next_payout_date"
                    }
                  },
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "platform_credits": [
                    {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  ],
                  "privacy_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "product_tax_code": {
                    "product_tax_code": {
                      "key": "value"
                    }
                  },
                  "published_reviews_count": 1,
                  "recommended_actions": [
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    },
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    }
                  ],
                  "reports": {
                    "direct_count": 1,
                    "total_count": 1
                  },
                  "require_2fa": true,
                  "required_actions": [
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "status": "required",
                      "title": "title"
                    },
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "status": "required",
                      "title": "title"
                    }
                  ],
                  "return_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "rewards": [
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_progress": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "status": "in_progress"
                    },
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_progress": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "status": "in_progress"
                    }
                  ],
                  "route": "route",
                  "send_customer_emails": true,
                  "shipping_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "show_joined_whops": true,
                  "show_reviews_dtc": true,
                  "show_user_directory": true,
                  "social_links": [
                    {
                      "id": "id",
                      "title": "title",
                      "url": "url",
                      "website": "x"
                    },
                    {
                      "id": "id",
                      "title": "title",
                      "url": "url",
                      "website": "x"
                    }
                  ],
                  "statement_descriptor": "statement_descriptor",
                  "status": "status",
                  "status_reason": "status_reason",
                  "store_page_config": {
                    "accent_color": "ruby",
                    "layout": "featured",
                    "profile_variant": "personal",
                    "whop_affiliate_link": true
                  },
                  "target_audience": "target_audience",
                  "tax_collection_enabled_states": [
                    "tax_collection_enabled_states",
                    "tax_collection_enabled_states"
                  ],
                  "tax_identifiers": [
                    {
                      "id": "id",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "tax_id_value",
                      "validation": {
                        "reason": "invalid_format",
                        "status": "unverified"
                      }
                    },
                    {
                      "id": "id",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "tax_id_value",
                      "validation": {
                        "reason": "invalid_format",
                        "status": "unverified"
                      }
                    }
                  ],
                  "tax_remitted_by": "whop",
                  "tax_type": "inclusive",
                  "terms_of_service": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "three_ds_level": "mandate_challenge",
                  "title": "title",
                  "total_earned_usd": 1.1,
                  "total_usd": "total_usd",
                  "trading": {
                    "account_id": "account_id",
                    "hyperliquid": {
                      "address": "address",
                      "depositable": "depositable",
                      "margin_summary": {
                        "account_value": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "total_margin_used": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "total_position_notional": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "withdrawable": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        }
                      },
                      "positions": [
                        {
                          "entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "hyperliquid": null,
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        },
                        {
                          "entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "hyperliquid": null,
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        }
                      ],
                      "websocket_subscriptions": [
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        },
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        }
                      ],
                      "websocket_url": "websocket_url"
                    },
                    "id": "id",
                    "object": "trading_account",
                    "provider": "hyperliquid",
                    "spot": {
                      "holdings": [
                        {
                          "average_entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "cost_basis": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl_percentage": 1.1
                        },
                        {
                          "average_entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "cost_basis": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl_percentage": 1.1
                        }
                      ]
                    },
                    "user_id": "user_id"
                  },
                  "use_logo_as_opengraph_image_fallback": true,
                  "verification": {
                    "verification": {
                      "key": "value"
                    }
                  },
                  "volume_l30d_usd": 1.1,
                  "volume_usd": 1.1,
                  "wallet": {
                    "address": "address",
                    "id": "id",
                    "network": "solana"
                  },
                  "website": "website",
                  "whop_partner_enabled_at": "whop_partner_enabled_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Account(
            adsSpendUsd: Nullable<Double>.value(1.1),
            averageReviewRating: 1.1,
            balances: [
                AccountBalanceToken(
                    balance: "balance",
                    breakdown: AccountBalanceBreakdown(
                        available: "available",
                        finishingSettlement: "finishing_settlement",
                        inTransit: "in_transit",
                        pending: "pending",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            ),
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            )
                        ],
                        perps: "perps",
                        reserve: "reserve"
                    ),
                    iconUrl: Nullable<String>.value("icon_url"),
                    name: "name",
                    priceUsd: Nullable<Double>.value(1.1),
                    symbol: "symbol",
                    valueUsd: Nullable<String>.value("value_usd")
                ),
                AccountBalanceToken(
                    balance: "balance",
                    breakdown: AccountBalanceBreakdown(
                        available: "available",
                        finishingSettlement: "finishing_settlement",
                        inTransit: "in_transit",
                        pending: "pending",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            ),
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            )
                        ],
                        perps: "perps",
                        reserve: "reserve"
                    ),
                    iconUrl: Nullable<String>.value("icon_url"),
                    name: "name",
                    priceUsd: Nullable<Double>.value(1.1),
                    symbol: "symbol",
                    valueUsd: Nullable<String>.value("value_usd")
                )
            ],
            bannerImageUrl: Nullable<String>.value("banner_image_url"),
            businessAddress: Nullable<[String: JSONValue]>.value([
                "business_address": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            businessName: Nullable<String>.value("business_name"),
            businessType: Nullable<String>.value("business_type"),
            canTransferPendingBalanceToChildren: true,
            cancellationPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            capabilities: Nullable<AccountCapabilities>.value(AccountCapabilities(
                acceptBankPayments: AccountCapabilitiesAcceptBankPayments.active,
                acceptBnplPayments: AccountCapabilitiesAcceptBnplPayments.active,
                acceptCardPayments: AccountCapabilitiesAcceptCardPayments.active,
                acceptCardPresentPayments: AccountCapabilitiesAcceptCardPresentPayments.active,
                bankDeposit: AccountCapabilitiesBankDeposit.active,
                cardDeposit: AccountCapabilitiesCardDeposit.active,
                cardIssuing: AccountCapabilitiesCardIssuing.active,
                cryptoDeposit: AccountCapabilitiesCryptoDeposit.active,
                cryptoPayout: AccountCapabilitiesCryptoPayout.active,
                instantPayout: AccountCapabilitiesInstantPayout.active,
                runAds: AccountCapabilitiesRunAds.active,
                standardPayout: AccountCapabilitiesStandardPayout.active,
                transfer: AccountCapabilitiesTransfer.active
            )),
            cardPresentReadiness: Nullable<[AccountCardPresentReadiness]>.value([
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "supported_countries",
                        "supported_countries"
                    ]
                ),
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "supported_countries",
                        "supported_countries"
                    ]
                )
            ]),
            cards: Nullable<AccountCards>.value(AccountCards(
                declineReason: Nullable<AccountCardsDeclineReason>.value(AccountCardsDeclineReason.compromisedIdentity),
                kind: Nullable<AccountCardsKind>.value(AccountCardsKind.individual),
                status: AccountCardsStatus.approved
            )),
            collectVatId: true,
            companyFormation: AccountCompanyFormation(
                documents: Optional([
                    AccountCompanyFormationDocument(
                        id: "id",
                        name: "name",
                        type: "type",
                        url: "url"
                    ),
                    AccountCompanyFormationDocument(
                        id: "id",
                        name: "name",
                        type: "type",
                        url: "url"
                    )
                ]),
                einRegistered: Optional(true),
                legalName: Optional(Nullable<String>.value("legal_name")),
                signatures: Optional(AccountCompanyFormationSignatures(
                    form8821: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("expires_at"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("url")
                    )),
                    ss4: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("expires_at"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("url")
                    ))
                )),
                stateRegistered: Optional(true),
                status: Optional(AccountCompanyFormationStatus.draft)
            ),
            country: Nullable<String>.value("country"),
            createdAt: "created_at",
            customersL30D: Nullable<Int>.value(1),
            deletedAt: Nullable<String>.value("deleted_at"),
            description: Nullable<String>.value("description"),
            disputeFighterEnabled: true,
            disputeRate: Nullable<Double>.value(1.1),
            economicIntelligence: true,
            email: Nullable<String>.value("email"),
            eula: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            externalId: Nullable<String>.value("external_id"),
            financing: Nullable<AccountFinancing>.value(AccountFinancing(
                applicationId: "application_id",
                status: AccountFinancingStatus.requiresCollection
            )),
            fundsReleaseAt: Nullable<String>.value("funds_release_at"),
            homePreferences: [
                AccountHomePreferencesItem.hideMemberCount,
                AccountHomePreferencesItem.hideMemberCount
            ],
            id: "id",
            industryType: Nullable<String>.value("industry_type"),
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            level: Nullable<AccountLevel>.value(AccountLevel(
                accountLevel: 1,
                current: 1,
                points: 1,
                pointsBySource: OwnerLevelPoints(
                    actions: 1,
                    ads: 1,
                    cards: 1,
                    partners: 1,
                    trading: 1
                ),
                resetsAt: "resets_at"
            )),
            logoUrl: Nullable<String>.value("logo_url"),
            merchantOfRecord: Nullable<AccountMerchantOfRecord>.value(AccountMerchantOfRecord.whop),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            negativeBalanceLiability: Nullable<AccountNegativeBalanceLiability>.value(AccountNegativeBalanceLiability.whop),
            onboardingType: Nullable<AccountOnboardingType>.value(AccountOnboardingType.platform),
            opengraphImageUrl: Nullable<String>.value("opengraph_image_url"),
            opengraphImageVariant: Nullable<AccountOpengraphImageVariant>.value(AccountOpengraphImageVariant.white),
            orchestrationEnabled: true,
            otherBusinessDescription: Nullable<String>.value("other_business_description"),
            otherIndustryDescription: Nullable<String>.value("other_industry_description"),
            owner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            parentAccount: Nullable<AccountParent>.value(AccountParent(
                fees: Optional([
                    "fees": AccountParentFeesValue(
                        fixedFeeUsd: 1.1,
                        percentageFee: 1.1
                    )
                ]),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            partner: Optional(Nullable<AccountPartner>.value(AccountPartner(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                email: Nullable<String>.value("email"),
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                    id: "id",
                    title: "title"
                )),
                username: "username",
                whopPartnerVerifiedAt: Nullable<String>.value("whop_partner_verified_at")
            ))),
            paymentControls: Nullable<AccountPaymentControls>.value(AccountPaymentControls(
                checkoutLimit: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl(
                    locked: true,
                    thresholdUsd: Nullable<Double>.value(1.1)
                ),
                disputeAlertFeeUsd: Nullable<Double>.value(1.1),
                disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                    enrolled: true,
                    status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
                )),
                enforce3Ds: true,
                financingDisabled: true,
                highRiskProcessingFeePercentage: 1.1,
                paymentMethodWarnings: [
                    [
                        "payment_method_warnings": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    [
                        "payment_method_warnings": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                ],
                pendingAutoTopupFeePercentage: 1.1,
                pendingBalanceDelayDays: 1,
                reserve: AccountReserveControl(
                    amount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    holdPeriodDays: 1,
                    percentage: Nullable<Double>.value(1.1),
                    setBy: AccountReserveControlSetBy.whop
                ),
                resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl(
                    cardThresholdUsd: Nullable<Double>.value(1.1),
                    financingThresholdUsd: Nullable<Double>.value(1.1),
                    locked: true,
                    message: Nullable<String>.value("message"),
                    paypalThresholdUsd: Nullable<Double>.value(1.1)
                ),
                restrictedPaymentMethods: [
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa,
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa
                ],
                undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>.value(AccountPaymentControlsUndatedPendingReason.kycIncomplete),
                withdrawalSchedule: AccountWithdrawalScheduleControl(
                    day: Nullable<Int>.value(1),
                    frequency: AccountWithdrawalScheduleControlFrequency.manual,
                    nextPayoutDate: Nullable<String>.value("next_payout_date")
                )
            )),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            platformCredits: [
                Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            ],
            privacyPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            productTaxCode: Nullable<[String: JSONValue]>.value([
                "product_tax_code": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            publishedReviewsCount: 1,
            recommendedActions: Nullable<[AccountRecommendedAction]>.value([
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                ),
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                )
            ]),
            reports: Optional(TeamReports(
                directCount: 1,
                totalCount: 1
            )),
            require2Fa: true,
            requiredActions: Nullable<[AccountRequiredAction]>.value([
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: Nullable<String>.value("cta"),
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    status: AccountRequiredActionStatus.required,
                    title: "title"
                ),
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: Nullable<String>.value("cta"),
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    status: AccountRequiredActionStatus.required,
                    title: "title"
                )
            ]),
            returnPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            rewards: Optional([
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationProgress: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                ),
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationProgress: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                )
            ]),
            route: "route",
            sendCustomerEmails: true,
            shippingPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            showJoinedWhops: true,
            showReviewsDtc: true,
            showUserDirectory: true,
            socialLinks: [
                AccountSocialLink(
                    id: "id",
                    title: Nullable<String>.value("title"),
                    url: "url",
                    website: AccountSocialLinkWebsite.x
                ),
                AccountSocialLink(
                    id: "id",
                    title: Nullable<String>.value("title"),
                    url: "url",
                    website: AccountSocialLinkWebsite.x
                )
            ],
            statementDescriptor: Nullable<String>.value("statement_descriptor"),
            status: Nullable<String>.value("status"),
            statusReason: Nullable<String>.value("status_reason"),
            storePageConfig: AccountStorePageConfig(
                accentColor: Nullable<AccountStorePageConfigAccentColor>.value(AccountStorePageConfigAccentColor.ruby),
                layout: Nullable<AccountStorePageConfigLayout>.value(AccountStorePageConfigLayout.featured),
                profileVariant: Nullable<AccountStorePageConfigProfileVariant>.value(AccountStorePageConfigProfileVariant.personal),
                whopAffiliateLink: true
            ),
            targetAudience: Nullable<String>.value("target_audience"),
            taxCollectionEnabledStates: [
                "tax_collection_enabled_states",
                "tax_collection_enabled_states"
            ],
            taxIdentifiers: [
                AccountTaxIdentifier(
                    id: "id",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "tax_id_value",
                    validation: AccountTaxValidation(
                        reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                        status: AccountTaxValidationStatus.unverified
                    )
                ),
                AccountTaxIdentifier(
                    id: "id",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "tax_id_value",
                    validation: AccountTaxValidation(
                        reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                        status: AccountTaxValidationStatus.unverified
                    )
                )
            ],
            taxRemittedBy: Nullable<AccountTaxRemittedBy>.value(AccountTaxRemittedBy.whop),
            taxType: Nullable<AccountTaxType>.value(AccountTaxType.inclusive),
            termsOfService: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            threeDsLevel: Nullable<AccountThreeDsLevel>.value(AccountThreeDsLevel.mandateChallenge),
            title: "title",
            totalEarnedUsd: Nullable<Double>.value(1.1),
            totalUsd: Nullable<String>.value("total_usd"),
            trading: Nullable<TradingAccount>.value(TradingAccount(
                accountId: Nullable<String>.value("account_id"),
                hyperliquid: Nullable<TradingHyperliquidAccount>.value(TradingHyperliquidAccount(
                    address: "address",
                    depositable: Nullable<String>.value("depositable"),
                    marginSummary: Nullable<TradingMarginSummary>.value(TradingMarginSummary(
                        accountValue: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        totalMarginUsed: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        totalPositionNotional: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        withdrawable: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )
                    )),
                    positions: Nullable<[TradingPosition]>.value([
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            hyperliquid: .null,
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        ),
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            hyperliquid: .null,
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        )
                    ]),
                    websocketSubscriptions: [
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        ),
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        )
                    ],
                    websocketUrl: "websocket_url"
                )),
                id: "id",
                object: TradingAccountObject.tradingAccount,
                provider: TradingAccountProvider.hyperliquid,
                spot: Nullable<TradingSpotAccount>.value(TradingSpotAccount(
                    holdings: [
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            costBasis: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                        ),
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            costBasis: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                        )
                    ]
                )),
                userId: Nullable<String>.value("user_id")
            )),
            useLogoAsOpengraphImageFallback: true,
            verification: [
                "verification": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            volumeL30DUsd: Nullable<Double>.value(1.1),
            volumeUsd: Nullable<Double>.value(1.1),
            wallet: Nullable<AccountWallet>.value(AccountWallet(
                address: "address",
                id: "id",
                network: AccountWalletNetwork.solana
            )),
            website: Nullable<String>.value("website"),
            whopPartnerEnabledAt: Optional(Nullable<String>.value("whop_partner_enabled_at"))
        )
        let response = try await client.accounts.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func formCompany1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "checkout_session_id": "ch_xxxxxxxxxxxxxx",
                  "checkout_url": "https://whop.com/checkout/ch_xxxxxxxxxxxxxx/",
                  "currency": "usd",
                  "total": 40000
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = FormCompanyAccountsResponse(
            checkoutSessionId: "ch_xxxxxxxxxxxxxx",
            checkoutUrl: "https://whop.com/checkout/ch_xxxxxxxxxxxxxx/",
            currency: "usd",
            total: 40000
        )
        let response = try await client.accounts.formCompany(
            id: "id",
            request: .init(
                businessAddress: FormCompanyAccountsRequestBusinessAddress(
                    city: "Austin",
                    country: "US",
                    line1: "4180 Burnet Rd",
                    line2: "Suite 2",
                    postalCode: "78756",
                    state: "TX"
                ),
                businessName: "Shine Time Auto Detailing",
                businessPhone: "+15125550142",
                businessWebsite: "https://shinetime.example",
                entitySuffix: .llc,
                entityType: .llc,
                expediteEin: true,
                formationState: .wy,
                founders: [
                    FormCompanyAccountsRequestFoundersItem(
                        address: FormCompanyAccountsRequestFoundersItemAddress(
                            city: "Austin",
                            country: "US",
                            line1: "907 Ridgemont Dr",
                            line2: "Apt 4",
                            postalCode: "78704",
                            state: "TX"
                        ),
                        dateOfBirth: "1988-03-14",
                        email: "marcus@shinetime.example",
                        firstName: "Marcus",
                        isPrimary: true,
                        lastName: "Webb",
                        ownershipPercentage: 100,
                        phone: "+15125550142",
                        roles: [
                            .president
                        ],
                        ssn: "123-45-6789"
                    )
                ],
                shareStructure: FormCompanyAccountsRequestShareStructure(
                    numberOfShares: 123,
                    value: 123
                ),
                useRegisteredAgent: true
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func formCompany2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "checkout_session_id": "checkout_session_id",
                  "checkout_url": "checkout_url",
                  "currency": "currency",
                  "total": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = FormCompanyAccountsResponse(
            checkoutSessionId: "checkout_session_id",
            checkoutUrl: "checkout_url",
            currency: "currency",
            total: 1
        )
        let response = try await client.accounts.formCompany(
            id: "id",
            request: .init(
                businessName: "business_name",
                formationState: .al,
                founders: [
                    FormCompanyAccountsRequestFoundersItem(
                        address: FormCompanyAccountsRequestFoundersItemAddress(
                            city: "city",
                            country: "country",
                            line1: "line1",
                            postalCode: "postal_code",
                            state: "state"
                        ),
                        email: "email",
                        firstName: "first_name",
                        isPrimary: true,
                        lastName: "last_name",
                        phone: "phone"
                    ),
                    FormCompanyAccountsRequestFoundersItem(
                        address: FormCompanyAccountsRequestFoundersItemAddress(
                            city: "city",
                            country: "country",
                            line1: "line1",
                            postalCode: "postal_code",
                            state: "state"
                        ),
                        email: "email",
                        firstName: "first_name",
                        isPrimary: true,
                        lastName: "last_name",
                        phone: "phone"
                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retryAdsPayment1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "queued": true
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RetryAdsPaymentAccountsResponse(
            accountId: "biz_xxxxxxxxxxxxxx",
            queued: true
        )
        let response = try await client.accounts.retryAdsPayment(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retryAdsPayment2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "account_id",
                  "queued": true
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RetryAdsPaymentAccountsResponse(
            accountId: "account_id",
            queued: true
        )
        let response = try await client.accounts.retryAdsPayment(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func suspend1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_spend_usd": 0,
                  "average_review_rating": 0,
                  "balances": [
                    {
                      "balance": "1500.0",
                      "breakdown": {
                        "available": "1500.0",
                        "finishing_settlement": "0",
                        "in_transit": "0",
                        "pending": "0",
                        "pending_settlements": [
                          {
                            "amount": "0.0",
                            "date": "2026-01-01"
                          }
                        ],
                        "perps": "0",
                        "reserve": "0"
                      },
                      "icon_url": "https://assets.whop.com/tokens/usdt.png",
                      "name": "Tether USD",
                      "price_usd": 1,
                      "symbol": "USDT",
                      "value_usd": "1500.00"
                    }
                  ],
                  "banner_image_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "business_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "4180 Burnet Rd",
                    "line2": "Suite 2",
                    "postal_code": "78756",
                    "state": "TX"
                  },
                  "business_name": "Shine Time Auto Detailing, LLC",
                  "business_type": "services",
                  "can_transfer_pending_balance_to_children": false,
                  "cancellation_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "capabilities": {
                    "accept_bank_payments": "active",
                    "accept_bnpl_payments": "active",
                    "accept_card_payments": "active",
                    "accept_card_present_payments": "active",
                    "bank_deposit": "active",
                    "card_deposit": "active",
                    "card_issuing": "active",
                    "crypto_deposit": "active",
                    "crypto_payout": "active",
                    "instant_payout": "active",
                    "run_ads": "active",
                    "standard_payout": "active",
                    "transfer": "active"
                  },
                  "card_present_readiness": [
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "AT"
                      ]
                    }
                  ],
                  "cards": {
                    "decline_reason": "compromised_identity",
                    "kind": "individual",
                    "status": "approved"
                  },
                  "collect_vat_id": false,
                  "company_formation": {
                    "documents": [
                      {
                        "id": "file_xxxxxxxxxxxxxx",
                        "name": "Articles of Organization",
                        "type": "articles_of_organization",
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/audio/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                      }
                    ],
                    "ein_registered": false,
                    "legal_name": "Shine Time Auto Detailing, LLC",
                    "signatures": {
                      "form8821": {
                        "expires_at": "2026-01-01T12:00:00.000Z",
                        "status": "pending",
                        "url": "https://sign.doola.com/shine-time-auto-detailing/form8821"
                      },
                      "ss4": {
                        "expires_at": "2026-01-01T12:00:00.000Z",
                        "status": "pending",
                        "url": "https://sign.doola.com/shine-time-auto-detailing/form8821"
                      }
                    },
                    "state_registered": true,
                    "status": "draft"
                  },
                  "country": "us",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customers_l30d": 1,
                  "deleted_at": "2026-01-01T12:00:00.000Z",
                  "description": "Mobile ceramic coating, paint correction, and interior detailing across the Austin metro.",
                  "dispute_fighter_enabled": false,
                  "dispute_rate": 0,
                  "economic_intelligence": false,
                  "email": "marcus@shinetime.example",
                  "eula": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "external_id": "connected_account_123",
                  "financing": {
                    "application_id": "inrq_xxxxxxxxxxxxxx",
                    "status": "requires_collection"
                  },
                  "funds_release_at": "funds_release_at",
                  "home_preferences": [
                    "hide_member_count"
                  ],
                  "id": "biz_xxxxxxxxxxxxxx",
                  "industry_type": "car_detailing",
                  "invoice_prefix": "INV",
                  "level": {
                    "account_level": 0,
                    "current": 0,
                    "points": 0,
                    "points_by_source": {
                      "actions": 0,
                      "ads": 0,
                      "cards": 0,
                      "partners": 0,
                      "trading": 0
                    },
                    "resets_at": "2026-01-01T12:00:00.000Z"
                  },
                  "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "merchant_of_record": "whop",
                  "metadata": {
                    "external_id": "connected_account_123"
                  },
                  "negative_balance_liability": "whop",
                  "onboarding_type": "platform",
                  "opengraph_image_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                  "opengraph_image_variant": "white",
                  "orchestration_enabled": true,
                  "other_business_description": "other_business_description",
                  "other_industry_description": "other_industry_description",
                  "owner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "parent_account": {
                    "fees": {
                      "crypto_swap_markup": {
                        "fixed_fee_usd": 0,
                        "percentage_fee": 3
                      },
                      "transfer_markup": {
                        "fixed_fee_usd": 0,
                        "percentage_fee": 0
                      }
                    },
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-holdings",
                    "title": "Shine Time Holdings"
                  },
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "email": "email",
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "referring_account": {
                      "id": "biz_xxxxxxxxxxxxxx",
                      "title": "Shine Time Auto Detailing"
                    },
                    "username": "username",
                    "whop_partner_verified_at": "whop_partner_verified_at"
                  },
                  "payment_controls": {
                    "checkout_limit": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "dispute_alert_auto_refund": {
                      "locked": false,
                      "threshold_usd": 500
                    },
                    "dispute_alert_fee_usd": 29,
                    "dispute_insurance": {
                      "enrolled": true,
                      "status": "calibrating"
                    },
                    "enforce_3ds": false,
                    "financing_disabled": false,
                    "high_risk_processing_fee_percentage": 0,
                    "payment_method_warnings": [
                      {
                        "key": "value"
                      }
                    ],
                    "pending_auto_topup_fee_percentage": 2,
                    "pending_balance_delay_days": 0,
                    "reserve": {
                      "amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "hold_period_days": 14,
                      "percentage": 15,
                      "set_by": "whop"
                    },
                    "resolution_center_auto_refund": {
                      "card_threshold_usd": 49.99,
                      "financing_threshold_usd": 25,
                      "locked": false,
                      "message": "We refunded your payment. Sorry it didn't work out.",
                      "paypal_threshold_usd": 40
                    },
                    "restricted_payment_methods": [
                      "card_visa"
                    ],
                    "undated_pending_reason": "kyc_incomplete",
                    "withdrawal_schedule": {
                      "day": 1,
                      "frequency": "manual",
                      "next_payout_date": "next_payout_date"
                    }
                  },
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "platform_credits": [
                    {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  ],
                  "privacy_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "product_tax_code": {
                    "id": "ptc_xxxxxxxxxxxxxx",
                    "name": "Services",
                    "product_type": "services"
                  },
                  "published_reviews_count": 0,
                  "recommended_actions": [
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    }
                  ],
                  "reports": {
                    "direct_count": 0,
                    "total_count": 0
                  },
                  "require_2fa": false,
                  "required_actions": [
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "standard_payout"
                      ],
                      "cta": "https://whop.com/dashboard/biz_xxxxxxxxxxxxxx/balance/",
                      "cta_label": "Verify now",
                      "description": "Complete verification to withdraw your earnings.",
                      "icon_url": "https://whop.com/illustrations/orange/shield.svg",
                      "status": "required",
                      "title": "Complete your identity verification"
                    }
                  ],
                  "return_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "rewards": [
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "qualification_progress": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "status": "in_progress"
                    }
                  ],
                  "route": "jordan",
                  "send_customer_emails": false,
                  "shipping_policy": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "show_joined_whops": true,
                  "show_reviews_dtc": true,
                  "show_user_directory": true,
                  "social_links": [
                    {
                      "id": "social_1",
                      "title": "@shinetimedetail",
                      "url": "https://instagram.com/shinetimedetail",
                      "website": "x"
                    }
                  ],
                  "statement_descriptor": "BUSINESS",
                  "status": "active",
                  "status_reason": "Suspended - Fraudulent activity",
                  "store_page_config": {
                    "accent_color": "ruby",
                    "layout": "featured",
                    "profile_variant": "personal",
                    "whop_affiliate_link": true
                  },
                  "target_audience": "Owners of new and enthusiast vehicles in Austin, TX",
                  "tax_collection_enabled_states": [
                    "AL"
                  ],
                  "tax_identifiers": [
                    {
                      "id": "txid_xxxxxxxxxxxxxx",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "DE123456789",
                      "validation": {
                        "reason": null,
                        "status": "unverified"
                      }
                    }
                  ],
                  "tax_remitted_by": "whop",
                  "tax_type": "inclusive",
                  "terms_of_service": {
                    "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                    "content_type": "image/png",
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "duration_seconds": 1.1,
                    "filename": "coating-manual.pdf",
                    "height": 100,
                    "id": "file_xxxxxxxxxxxxxx",
                    "multipart_chunk_size": 5242880,
                    "multipart_upload_id": "upload-id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                      }
                    ],
                    "object": "file",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": false,
                    "size": 76,
                    "upload_headers": {
                      "key": "value"
                    },
                    "upload_status": "pending",
                    "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                    "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 100
                  },
                  "three_ds_level": "mandate_challenge",
                  "title": "Shine Time Auto Detailing",
                  "total_earned_usd": 0,
                  "total_usd": "50.00",
                  "trading": {
                    "account_id": "account_id",
                    "hyperliquid": {
                      "address": "address",
                      "depositable": "depositable",
                      "margin_summary": {
                        "account_value": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "total_margin_used": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "total_position_notional": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "withdrawable": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        }
                      },
                      "positions": [
                        {
                          "entry_price": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "hyperliquid": {
                            "cumulative_funding": {
                              "all_time": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "since_change": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "since_open": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              }
                            },
                            "leverage": {
                              "type": "cross",
                              "value": 1
                            },
                            "liquidation_price": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "margin_used": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "return_on_equity": "return_on_equity"
                          },
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          }
                        }
                      ],
                      "websocket_subscriptions": [
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        }
                      ],
                      "websocket_url": "websocket_url"
                    },
                    "id": "id",
                    "object": "trading_account",
                    "provider": "hyperliquid",
                    "spot": {
                      "holdings": [
                        {
                          "average_entry_price": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "cost_basis": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "unrealized_pnl": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "unrealized_pnl_percentage": null
                        }
                      ]
                    },
                    "user_id": "user_id"
                  },
                  "use_logo_as_opengraph_image_fallback": false,
                  "verification": {
                    "business": null,
                    "individual": null
                  },
                  "volume_l30d_usd": 0,
                  "volume_usd": 1.1,
                  "wallet": {
                    "address": "0xabc123",
                    "id": "cwal_xxxxxxxxxxxxxx",
                    "network": "solana"
                  },
                  "website": "https://shinetimedetail.com",
                  "whop_partner_enabled_at": "whop_partner_enabled_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Account(
            adsSpendUsd: Nullable<Double>.value(0),
            averageReviewRating: 0,
            balances: [
                AccountBalanceToken(
                    balance: "1500.0",
                    breakdown: AccountBalanceBreakdown(
                        available: "1500.0",
                        finishingSettlement: "0",
                        inTransit: "0",
                        pending: "0",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "0.0",
                                date: "2026-01-01"
                            )
                        ],
                        perps: "0",
                        reserve: "0"
                    ),
                    iconUrl: Nullable<String>.value("https://assets.whop.com/tokens/usdt.png"),
                    name: "Tether USD",
                    priceUsd: Nullable<Double>.value(1),
                    symbol: "USDT",
                    valueUsd: Nullable<String>.value("1500.00")
                )
            ],
            bannerImageUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            businessAddress: Nullable<[String: JSONValue]>.value([
                "city": JSONValue.string("Austin"), 
                "country": JSONValue.string("US"), 
                "line1": JSONValue.string("4180 Burnet Rd"), 
                "line2": JSONValue.string("Suite 2"), 
                "postal_code": JSONValue.string("78756"), 
                "state": JSONValue.string("TX")
            ]),
            businessName: Nullable<String>.value("Shine Time Auto Detailing, LLC"),
            businessType: Nullable<String>.value("services"),
            canTransferPendingBalanceToChildren: false,
            cancellationPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            capabilities: Nullable<AccountCapabilities>.value(AccountCapabilities(
                acceptBankPayments: AccountCapabilitiesAcceptBankPayments.active,
                acceptBnplPayments: AccountCapabilitiesAcceptBnplPayments.active,
                acceptCardPayments: AccountCapabilitiesAcceptCardPayments.active,
                acceptCardPresentPayments: AccountCapabilitiesAcceptCardPresentPayments.active,
                bankDeposit: AccountCapabilitiesBankDeposit.active,
                cardDeposit: AccountCapabilitiesCardDeposit.active,
                cardIssuing: AccountCapabilitiesCardIssuing.active,
                cryptoDeposit: AccountCapabilitiesCryptoDeposit.active,
                cryptoPayout: AccountCapabilitiesCryptoPayout.active,
                instantPayout: AccountCapabilitiesInstantPayout.active,
                runAds: AccountCapabilitiesRunAds.active,
                standardPayout: AccountCapabilitiesStandardPayout.active,
                transfer: AccountCapabilitiesTransfer.active
            )),
            cardPresentReadiness: Nullable<[AccountCardPresentReadiness]>.value([
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "AT"
                    ]
                )
            ]),
            cards: Nullable<AccountCards>.value(AccountCards(
                declineReason: Nullable<AccountCardsDeclineReason>.value(AccountCardsDeclineReason.compromisedIdentity),
                kind: Nullable<AccountCardsKind>.value(AccountCardsKind.individual),
                status: AccountCardsStatus.approved
            )),
            collectVatId: false,
            companyFormation: AccountCompanyFormation(
                documents: Optional([
                    AccountCompanyFormationDocument(
                        id: "file_xxxxxxxxxxxxxx",
                        name: "Articles of Organization",
                        type: "articles_of_organization",
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/audio/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                    )
                ]),
                einRegistered: Optional(false),
                legalName: Optional(Nullable<String>.value("Shine Time Auto Detailing, LLC")),
                signatures: Optional(AccountCompanyFormationSignatures(
                    form8821: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("2026-01-01T12:00:00.000Z"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("https://sign.doola.com/shine-time-auto-detailing/form8821")
                    )),
                    ss4: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("2026-01-01T12:00:00.000Z"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("https://sign.doola.com/shine-time-auto-detailing/form8821")
                    ))
                )),
                stateRegistered: Optional(true),
                status: Optional(AccountCompanyFormationStatus.draft)
            ),
            country: Nullable<String>.value("us"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customersL30D: Nullable<Int>.value(1),
            deletedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            description: Nullable<String>.value("Mobile ceramic coating, paint correction, and interior detailing across the Austin metro."),
            disputeFighterEnabled: false,
            disputeRate: Nullable<Double>.value(0),
            economicIntelligence: false,
            email: Nullable<String>.value("marcus@shinetime.example"),
            eula: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            externalId: Nullable<String>.value("connected_account_123"),
            financing: Nullable<AccountFinancing>.value(AccountFinancing(
                applicationId: "inrq_xxxxxxxxxxxxxx",
                status: AccountFinancingStatus.requiresCollection
            )),
            fundsReleaseAt: Nullable<String>.value("funds_release_at"),
            homePreferences: [
                AccountHomePreferencesItem.hideMemberCount
            ],
            id: "biz_xxxxxxxxxxxxxx",
            industryType: Nullable<String>.value("car_detailing"),
            invoicePrefix: Nullable<String>.value("INV"),
            level: Nullable<AccountLevel>.value(AccountLevel(
                accountLevel: 0,
                current: 0,
                points: 0,
                pointsBySource: OwnerLevelPoints(
                    actions: 0,
                    ads: 0,
                    cards: 0,
                    partners: 0,
                    trading: 0
                ),
                resetsAt: "2026-01-01T12:00:00.000Z"
            )),
            logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            merchantOfRecord: Nullable<AccountMerchantOfRecord>.value(AccountMerchantOfRecord.whop),
            metadata: [
                "external_id": JSONValue.string("connected_account_123")
            ],
            negativeBalanceLiability: Nullable<AccountNegativeBalanceLiability>.value(AccountNegativeBalanceLiability.whop),
            onboardingType: Nullable<AccountOnboardingType>.value(AccountOnboardingType.platform),
            opengraphImageUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
            opengraphImageVariant: Nullable<AccountOpengraphImageVariant>.value(AccountOpengraphImageVariant.white),
            orchestrationEnabled: true,
            otherBusinessDescription: Nullable<String>.value("other_business_description"),
            otherIndustryDescription: Nullable<String>.value("other_industry_description"),
            owner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            parentAccount: Nullable<AccountParent>.value(AccountParent(
                fees: Optional([
                    "crypto_swap_markup": AccountParentFeesValue(
                        fixedFeeUsd: 0,
                        percentageFee: 3
                    ), 
                    "transfer_markup": AccountParentFeesValue(
                        fixedFeeUsd: 0,
                        percentageFee: 0
                    )
                ]),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-holdings",
                title: "Shine Time Holdings"
            )),
            partner: Optional(Nullable<AccountPartner>.value(AccountPartner(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                email: Nullable<String>.value("email"),
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                    id: "biz_xxxxxxxxxxxxxx",
                    title: "Shine Time Auto Detailing"
                )),
                username: "username",
                whopPartnerVerifiedAt: Nullable<String>.value("whop_partner_verified_at")
            ))),
            paymentControls: Nullable<AccountPaymentControls>.value(AccountPaymentControls(
                checkoutLimit: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl(
                    locked: false,
                    thresholdUsd: Nullable<Double>.value(500)
                ),
                disputeAlertFeeUsd: Nullable<Double>.value(29),
                disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                    enrolled: true,
                    status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
                )),
                enforce3Ds: false,
                financingDisabled: false,
                highRiskProcessingFeePercentage: 0,
                paymentMethodWarnings: [
                    [
                        "key": JSONValue.string("value")
                    ]
                ],
                pendingAutoTopupFeePercentage: 2,
                pendingBalanceDelayDays: 0,
                reserve: AccountReserveControl(
                    amount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    holdPeriodDays: 14,
                    percentage: Nullable<Double>.value(15),
                    setBy: AccountReserveControlSetBy.whop
                ),
                resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl(
                    cardThresholdUsd: Nullable<Double>.value(49.99),
                    financingThresholdUsd: Nullable<Double>.value(25),
                    locked: false,
                    message: Nullable<String>.value("We refunded your payment. Sorry it didn't work out."),
                    paypalThresholdUsd: Nullable<Double>.value(40)
                ),
                restrictedPaymentMethods: [
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa
                ],
                undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>.value(AccountPaymentControlsUndatedPendingReason.kycIncomplete),
                withdrawalSchedule: AccountWithdrawalScheduleControl(
                    day: Nullable<Int>.value(1),
                    frequency: AccountWithdrawalScheduleControlFrequency.manual,
                    nextPayoutDate: Nullable<String>.value("next_payout_date")
                )
            )),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            platformCredits: [
                Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            ],
            privacyPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            productTaxCode: Nullable<[String: JSONValue]>.value([
                "id": JSONValue.string("ptc_xxxxxxxxxxxxxx"), 
                "name": JSONValue.string("Services"), 
                "product_type": JSONValue.string("services")
            ]),
            publishedReviewsCount: 0,
            recommendedActions: Nullable<[AccountRecommendedAction]>.value([
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                )
            ]),
            reports: Optional(TeamReports(
                directCount: 0,
                totalCount: 0
            )),
            require2Fa: false,
            requiredActions: Nullable<[AccountRequiredAction]>.value([
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "standard_payout"
                    ],
                    cta: Nullable<String>.value("https://whop.com/dashboard/biz_xxxxxxxxxxxxxx/balance/"),
                    ctaLabel: "Verify now",
                    description: "Complete verification to withdraw your earnings.",
                    iconUrl: Nullable<String>.value("https://whop.com/illustrations/orange/shield.svg"),
                    status: AccountRequiredActionStatus.required,
                    title: "Complete your identity verification"
                )
            ]),
            returnPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            rewards: Optional([
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    qualificationProgress: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                )
            ]),
            route: "jordan",
            sendCustomerEmails: false,
            shippingPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            showJoinedWhops: true,
            showReviewsDtc: true,
            showUserDirectory: true,
            socialLinks: [
                AccountSocialLink(
                    id: "social_1",
                    title: Nullable<String>.value("@shinetimedetail"),
                    url: "https://instagram.com/shinetimedetail",
                    website: AccountSocialLinkWebsite.x
                )
            ],
            statementDescriptor: Nullable<String>.value("BUSINESS"),
            status: Nullable<String>.value("active"),
            statusReason: Nullable<String>.value("Suspended - Fraudulent activity"),
            storePageConfig: AccountStorePageConfig(
                accentColor: Nullable<AccountStorePageConfigAccentColor>.value(AccountStorePageConfigAccentColor.ruby),
                layout: Nullable<AccountStorePageConfigLayout>.value(AccountStorePageConfigLayout.featured),
                profileVariant: Nullable<AccountStorePageConfigProfileVariant>.value(AccountStorePageConfigProfileVariant.personal),
                whopAffiliateLink: true
            ),
            targetAudience: Nullable<String>.value("Owners of new and enthusiast vehicles in Austin, TX"),
            taxCollectionEnabledStates: [
                "AL"
            ],
            taxIdentifiers: [
                AccountTaxIdentifier(
                    id: "txid_xxxxxxxxxxxxxx",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "DE123456789",
                    validation: AccountTaxValidation(
                        reason: .null,
                        status: AccountTaxValidationStatus.unverified
                    )
                )
            ],
            taxRemittedBy: Nullable<AccountTaxRemittedBy>.value(AccountTaxRemittedBy.whop),
            taxType: Nullable<AccountTaxType>.value(AccountTaxType.inclusive),
            termsOfService: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                contentType: Nullable<String>.value("image/png"),
                createdAt: "2026-01-01T12:00:00.000Z",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("coating-manual.pdf"),
                height: Nullable<Int>.value(100),
                id: "file_xxxxxxxxxxxxxx",
                multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                    )
                ])),
                object: "file",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: false,
                size: Nullable<Int>.value(76),
                uploadHeaders: Optional([
                    "key": JSONValue.string("value")
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(100)
            )),
            threeDsLevel: Nullable<AccountThreeDsLevel>.value(AccountThreeDsLevel.mandateChallenge),
            title: "Shine Time Auto Detailing",
            totalEarnedUsd: Nullable<Double>.value(0),
            totalUsd: Nullable<String>.value("50.00"),
            trading: Nullable<TradingAccount>.value(TradingAccount(
                accountId: Nullable<String>.value("account_id"),
                hyperliquid: Nullable<TradingHyperliquidAccount>.value(TradingHyperliquidAccount(
                    address: "address",
                    depositable: Nullable<String>.value("depositable"),
                    marginSummary: Nullable<TradingMarginSummary>.value(TradingMarginSummary(
                        accountValue: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        totalMarginUsed: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        totalPositionNotional: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        withdrawable: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        )
                    )),
                    positions: Nullable<[TradingPosition]>.value([
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            hyperliquid: Nullable<TradingHyperliquidPosition>.value(TradingHyperliquidPosition(
                                cumulativeFunding: TradingCumulativeFunding(
                                    allTime: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    sinceChange: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    sinceOpen: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    ))
                                ),
                                leverage: TradingPositionLeverage(
                                    type: TradingPositionLeverageType.cross,
                                    value: 1
                                ),
                                liquidationPrice: Nullable<Money>.value(Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                )),
                                marginUsed: Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                ),
                                returnOnEquity: "return_on_equity"
                            )),
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )
                        )
                    ]),
                    websocketSubscriptions: [
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        )
                    ],
                    websocketUrl: "websocket_url"
                )),
                id: "id",
                object: TradingAccountObject.tradingAccount,
                provider: TradingAccountProvider.hyperliquid,
                spot: Nullable<TradingSpotAccount>.value(TradingSpotAccount(
                    holdings: [
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            costBasis: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            unrealizedPnl: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            unrealizedPnlPercentage: .null
                        )
                    ]
                )),
                userId: Nullable<String>.value("user_id")
            )),
            useLogoAsOpengraphImageFallback: false,
            verification: [
                "business": JSONValue.value, 
                "individual": JSONValue.value
            ],
            volumeL30DUsd: Nullable<Double>.value(0),
            volumeUsd: Nullable<Double>.value(1.1),
            wallet: Nullable<AccountWallet>.value(AccountWallet(
                address: "0xabc123",
                id: "cwal_xxxxxxxxxxxxxx",
                network: AccountWalletNetwork.solana
            )),
            website: Nullable<String>.value("https://shinetimedetail.com"),
            whopPartnerEnabledAt: Optional(Nullable<String>.value("whop_partner_enabled_at"))
        )
        let response = try await client.accounts.suspend(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func suspend2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_spend_usd": 1.1,
                  "average_review_rating": 1.1,
                  "balances": [
                    {
                      "balance": "balance",
                      "breakdown": {
                        "available": "available",
                        "finishing_settlement": "finishing_settlement",
                        "in_transit": "in_transit",
                        "pending": "pending",
                        "pending_settlements": [
                          {
                            "amount": "amount",
                            "date": "date"
                          },
                          {
                            "amount": "amount",
                            "date": "date"
                          }
                        ],
                        "perps": "perps",
                        "reserve": "reserve"
                      },
                      "icon_url": "icon_url",
                      "name": "name",
                      "price_usd": 1.1,
                      "symbol": "symbol",
                      "value_usd": "value_usd"
                    },
                    {
                      "balance": "balance",
                      "breakdown": {
                        "available": "available",
                        "finishing_settlement": "finishing_settlement",
                        "in_transit": "in_transit",
                        "pending": "pending",
                        "pending_settlements": [
                          {
                            "amount": "amount",
                            "date": "date"
                          },
                          {
                            "amount": "amount",
                            "date": "date"
                          }
                        ],
                        "perps": "perps",
                        "reserve": "reserve"
                      },
                      "icon_url": "icon_url",
                      "name": "name",
                      "price_usd": 1.1,
                      "symbol": "symbol",
                      "value_usd": "value_usd"
                    }
                  ],
                  "banner_image_url": "banner_image_url",
                  "business_address": {
                    "business_address": {
                      "key": "value"
                    }
                  },
                  "business_name": "business_name",
                  "business_type": "business_type",
                  "can_transfer_pending_balance_to_children": true,
                  "cancellation_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "capabilities": {
                    "accept_bank_payments": "active",
                    "accept_bnpl_payments": "active",
                    "accept_card_payments": "active",
                    "accept_card_present_payments": "active",
                    "bank_deposit": "active",
                    "card_deposit": "active",
                    "card_issuing": "active",
                    "crypto_deposit": "active",
                    "crypto_payout": "active",
                    "instant_payout": "active",
                    "run_ads": "active",
                    "standard_payout": "active",
                    "transfer": "active"
                  },
                  "card_present_readiness": [
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "supported_countries",
                        "supported_countries"
                      ]
                    },
                    {
                      "platform": "ios",
                      "status": "unsupported",
                      "supported_countries": [
                        "supported_countries",
                        "supported_countries"
                      ]
                    }
                  ],
                  "cards": {
                    "decline_reason": "compromised_identity",
                    "kind": "individual",
                    "status": "approved"
                  },
                  "collect_vat_id": true,
                  "company_formation": {
                    "documents": [
                      {
                        "id": "id",
                        "name": "name",
                        "type": "type",
                        "url": "url"
                      },
                      {
                        "id": "id",
                        "name": "name",
                        "type": "type",
                        "url": "url"
                      }
                    ],
                    "ein_registered": true,
                    "legal_name": "legal_name",
                    "signatures": {
                      "form8821": {
                        "expires_at": "expires_at",
                        "status": "pending",
                        "url": "url"
                      },
                      "ss4": {
                        "expires_at": "expires_at",
                        "status": "pending",
                        "url": "url"
                      }
                    },
                    "state_registered": true,
                    "status": "draft"
                  },
                  "country": "country",
                  "created_at": "created_at",
                  "customers_l30d": 1,
                  "deleted_at": "deleted_at",
                  "description": "description",
                  "dispute_fighter_enabled": true,
                  "dispute_rate": 1.1,
                  "economic_intelligence": true,
                  "email": "email",
                  "eula": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "external_id": "external_id",
                  "financing": {
                    "application_id": "application_id",
                    "status": "requires_collection"
                  },
                  "funds_release_at": "funds_release_at",
                  "home_preferences": [
                    "hide_member_count",
                    "hide_member_count"
                  ],
                  "id": "id",
                  "industry_type": "industry_type",
                  "invoice_prefix": "invoice_prefix",
                  "level": {
                    "account_level": 1,
                    "current": 1,
                    "points": 1,
                    "points_by_source": {
                      "actions": 1,
                      "ads": 1,
                      "cards": 1,
                      "partners": 1,
                      "trading": 1
                    },
                    "resets_at": "resets_at"
                  },
                  "logo_url": "logo_url",
                  "merchant_of_record": "whop",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "negative_balance_liability": "whop",
                  "onboarding_type": "platform",
                  "opengraph_image_url": "opengraph_image_url",
                  "opengraph_image_variant": "white",
                  "orchestration_enabled": true,
                  "other_business_description": "other_business_description",
                  "other_industry_description": "other_industry_description",
                  "owner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "parent_account": {
                    "fees": {
                      "fees": {
                        "fixed_fee_usd": 1.1,
                        "percentage_fee": 1.1
                      }
                    },
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "email": "email",
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "referring_account": {
                      "id": "id",
                      "title": "title"
                    },
                    "username": "username",
                    "whop_partner_verified_at": "whop_partner_verified_at"
                  },
                  "payment_controls": {
                    "checkout_limit": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "dispute_alert_auto_refund": {
                      "locked": true,
                      "threshold_usd": 1.1
                    },
                    "dispute_alert_fee_usd": 1.1,
                    "dispute_insurance": {
                      "enrolled": true,
                      "status": "calibrating"
                    },
                    "enforce_3ds": true,
                    "financing_disabled": true,
                    "high_risk_processing_fee_percentage": 1.1,
                    "payment_method_warnings": [
                      {
                        "payment_method_warnings": {
                          "key": "value"
                        }
                      },
                      {
                        "payment_method_warnings": {
                          "key": "value"
                        }
                      }
                    ],
                    "pending_auto_topup_fee_percentage": 1.1,
                    "pending_balance_delay_days": 1,
                    "reserve": {
                      "amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "hold_period_days": 1,
                      "percentage": 1.1,
                      "set_by": "whop"
                    },
                    "resolution_center_auto_refund": {
                      "card_threshold_usd": 1.1,
                      "financing_threshold_usd": 1.1,
                      "locked": true,
                      "message": "message",
                      "paypal_threshold_usd": 1.1
                    },
                    "restricted_payment_methods": [
                      "card_visa",
                      "card_visa"
                    ],
                    "undated_pending_reason": "kyc_incomplete",
                    "withdrawal_schedule": {
                      "day": 1,
                      "frequency": "manual",
                      "next_payout_date": "next_payout_date"
                    }
                  },
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "platform_credits": [
                    {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  ],
                  "privacy_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "product_tax_code": {
                    "product_tax_code": {
                      "key": "value"
                    }
                  },
                  "published_reviews_count": 1,
                  "recommended_actions": [
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    },
                    {
                      "action": "theme_business",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "impact_score": 1,
                      "reasoning": "reasoning",
                      "status": "optional",
                      "title": "title"
                    }
                  ],
                  "reports": {
                    "direct_count": 1,
                    "total_count": 1
                  },
                  "require_2fa": true,
                  "required_actions": [
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "status": "required",
                      "title": "title"
                    },
                    {
                      "action": "deposit_funds",
                      "blocked_capabilities": [
                        "blocked_capabilities",
                        "blocked_capabilities"
                      ],
                      "cta": "cta",
                      "cta_label": "cta_label",
                      "description": "description",
                      "icon_url": "icon_url",
                      "status": "required",
                      "title": "title"
                    }
                  ],
                  "return_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "rewards": [
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_progress": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "status": "in_progress"
                    },
                    {
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_progress": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "qualification_type": "sales",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "status": "in_progress"
                    }
                  ],
                  "route": "route",
                  "send_customer_emails": true,
                  "shipping_policy": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "show_joined_whops": true,
                  "show_reviews_dtc": true,
                  "show_user_directory": true,
                  "social_links": [
                    {
                      "id": "id",
                      "title": "title",
                      "url": "url",
                      "website": "x"
                    },
                    {
                      "id": "id",
                      "title": "title",
                      "url": "url",
                      "website": "x"
                    }
                  ],
                  "statement_descriptor": "statement_descriptor",
                  "status": "status",
                  "status_reason": "status_reason",
                  "store_page_config": {
                    "accent_color": "ruby",
                    "layout": "featured",
                    "profile_variant": "personal",
                    "whop_affiliate_link": true
                  },
                  "target_audience": "target_audience",
                  "tax_collection_enabled_states": [
                    "tax_collection_enabled_states",
                    "tax_collection_enabled_states"
                  ],
                  "tax_identifiers": [
                    {
                      "id": "id",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "tax_id_value",
                      "validation": {
                        "reason": "invalid_format",
                        "status": "unverified"
                      }
                    },
                    {
                      "id": "id",
                      "tax_id_type": "ad_nrt",
                      "tax_id_value": "tax_id_value",
                      "validation": {
                        "reason": "invalid_format",
                        "status": "unverified"
                      }
                    }
                  ],
                  "tax_remitted_by": "whop",
                  "tax_type": "inclusive",
                  "terms_of_service": {
                    "blurhash": "blurhash",
                    "content_type": "content_type",
                    "created_at": "created_at",
                    "duration_seconds": 1.1,
                    "filename": "filename",
                    "height": 1,
                    "id": "id",
                    "multipart_chunk_size": 1,
                    "multipart_upload_id": "multipart_upload_id",
                    "multipart_upload_urls": [
                      {
                        "part_number": 1,
                        "url": "url"
                      },
                      {
                        "part_number": 1,
                        "url": "url"
                      }
                    ],
                    "object": "object",
                    "optimized_url": "optimized_url",
                    "removed_by_moderation": true,
                    "size": 1,
                    "upload_headers": {
                      "upload_headers": {
                        "key": "value"
                      }
                    },
                    "upload_status": "pending",
                    "upload_url": "upload_url",
                    "url": "url",
                    "visibility": "public",
                    "waveform_url": "waveform_url",
                    "width": 1
                  },
                  "three_ds_level": "mandate_challenge",
                  "title": "title",
                  "total_earned_usd": 1.1,
                  "total_usd": "total_usd",
                  "trading": {
                    "account_id": "account_id",
                    "hyperliquid": {
                      "address": "address",
                      "depositable": "depositable",
                      "margin_summary": {
                        "account_value": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "total_margin_used": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "total_position_notional": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "withdrawable": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        }
                      },
                      "positions": [
                        {
                          "entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "hyperliquid": null,
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        },
                        {
                          "entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "hyperliquid": null,
                          "id": "id",
                          "market": "market",
                          "object": "trading_position",
                          "position_value": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "side": "long",
                          "size": "size",
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        }
                      ],
                      "websocket_subscriptions": [
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        },
                        {
                          "channel": "clearinghouse_state",
                          "message": "message"
                        }
                      ],
                      "websocket_url": "websocket_url"
                    },
                    "id": "id",
                    "object": "trading_account",
                    "provider": "hyperliquid",
                    "spot": {
                      "holdings": [
                        {
                          "average_entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "cost_basis": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl_percentage": 1.1
                        },
                        {
                          "average_entry_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "cost_basis": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "market": "market",
                          "realized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "unrealized_pnl_percentage": 1.1
                        }
                      ]
                    },
                    "user_id": "user_id"
                  },
                  "use_logo_as_opengraph_image_fallback": true,
                  "verification": {
                    "verification": {
                      "key": "value"
                    }
                  },
                  "volume_l30d_usd": 1.1,
                  "volume_usd": 1.1,
                  "wallet": {
                    "address": "address",
                    "id": "id",
                    "network": "solana"
                  },
                  "website": "website",
                  "whop_partner_enabled_at": "whop_partner_enabled_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Account(
            adsSpendUsd: Nullable<Double>.value(1.1),
            averageReviewRating: 1.1,
            balances: [
                AccountBalanceToken(
                    balance: "balance",
                    breakdown: AccountBalanceBreakdown(
                        available: "available",
                        finishingSettlement: "finishing_settlement",
                        inTransit: "in_transit",
                        pending: "pending",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            ),
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            )
                        ],
                        perps: "perps",
                        reserve: "reserve"
                    ),
                    iconUrl: Nullable<String>.value("icon_url"),
                    name: "name",
                    priceUsd: Nullable<Double>.value(1.1),
                    symbol: "symbol",
                    valueUsd: Nullable<String>.value("value_usd")
                ),
                AccountBalanceToken(
                    balance: "balance",
                    breakdown: AccountBalanceBreakdown(
                        available: "available",
                        finishingSettlement: "finishing_settlement",
                        inTransit: "in_transit",
                        pending: "pending",
                        pendingSettlements: [
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            ),
                            AccountBalanceSettlement(
                                amount: "amount",
                                date: "date"
                            )
                        ],
                        perps: "perps",
                        reserve: "reserve"
                    ),
                    iconUrl: Nullable<String>.value("icon_url"),
                    name: "name",
                    priceUsd: Nullable<Double>.value(1.1),
                    symbol: "symbol",
                    valueUsd: Nullable<String>.value("value_usd")
                )
            ],
            bannerImageUrl: Nullable<String>.value("banner_image_url"),
            businessAddress: Nullable<[String: JSONValue]>.value([
                "business_address": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            businessName: Nullable<String>.value("business_name"),
            businessType: Nullable<String>.value("business_type"),
            canTransferPendingBalanceToChildren: true,
            cancellationPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            capabilities: Nullable<AccountCapabilities>.value(AccountCapabilities(
                acceptBankPayments: AccountCapabilitiesAcceptBankPayments.active,
                acceptBnplPayments: AccountCapabilitiesAcceptBnplPayments.active,
                acceptCardPayments: AccountCapabilitiesAcceptCardPayments.active,
                acceptCardPresentPayments: AccountCapabilitiesAcceptCardPresentPayments.active,
                bankDeposit: AccountCapabilitiesBankDeposit.active,
                cardDeposit: AccountCapabilitiesCardDeposit.active,
                cardIssuing: AccountCapabilitiesCardIssuing.active,
                cryptoDeposit: AccountCapabilitiesCryptoDeposit.active,
                cryptoPayout: AccountCapabilitiesCryptoPayout.active,
                instantPayout: AccountCapabilitiesInstantPayout.active,
                runAds: AccountCapabilitiesRunAds.active,
                standardPayout: AccountCapabilitiesStandardPayout.active,
                transfer: AccountCapabilitiesTransfer.active
            )),
            cardPresentReadiness: Nullable<[AccountCardPresentReadiness]>.value([
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "supported_countries",
                        "supported_countries"
                    ]
                ),
                AccountCardPresentReadiness(
                    platform: AccountCardPresentReadinessPlatform.ios,
                    status: AccountCardPresentReadinessStatus.unsupported,
                    supportedCountries: [
                        "supported_countries",
                        "supported_countries"
                    ]
                )
            ]),
            cards: Nullable<AccountCards>.value(AccountCards(
                declineReason: Nullable<AccountCardsDeclineReason>.value(AccountCardsDeclineReason.compromisedIdentity),
                kind: Nullable<AccountCardsKind>.value(AccountCardsKind.individual),
                status: AccountCardsStatus.approved
            )),
            collectVatId: true,
            companyFormation: AccountCompanyFormation(
                documents: Optional([
                    AccountCompanyFormationDocument(
                        id: "id",
                        name: "name",
                        type: "type",
                        url: "url"
                    ),
                    AccountCompanyFormationDocument(
                        id: "id",
                        name: "name",
                        type: "type",
                        url: "url"
                    )
                ]),
                einRegistered: Optional(true),
                legalName: Optional(Nullable<String>.value("legal_name")),
                signatures: Optional(AccountCompanyFormationSignatures(
                    form8821: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("expires_at"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("url")
                    )),
                    ss4: Optional(AccountCompanyFormationSignatureRequest(
                        expiresAt: Optional("expires_at"),
                        status: AccountCompanyFormationSignatureRequestStatus.pending,
                        url: Optional("url")
                    ))
                )),
                stateRegistered: Optional(true),
                status: Optional(AccountCompanyFormationStatus.draft)
            ),
            country: Nullable<String>.value("country"),
            createdAt: "created_at",
            customersL30D: Nullable<Int>.value(1),
            deletedAt: Nullable<String>.value("deleted_at"),
            description: Nullable<String>.value("description"),
            disputeFighterEnabled: true,
            disputeRate: Nullable<Double>.value(1.1),
            economicIntelligence: true,
            email: Nullable<String>.value("email"),
            eula: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            externalId: Nullable<String>.value("external_id"),
            financing: Nullable<AccountFinancing>.value(AccountFinancing(
                applicationId: "application_id",
                status: AccountFinancingStatus.requiresCollection
            )),
            fundsReleaseAt: Nullable<String>.value("funds_release_at"),
            homePreferences: [
                AccountHomePreferencesItem.hideMemberCount,
                AccountHomePreferencesItem.hideMemberCount
            ],
            id: "id",
            industryType: Nullable<String>.value("industry_type"),
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            level: Nullable<AccountLevel>.value(AccountLevel(
                accountLevel: 1,
                current: 1,
                points: 1,
                pointsBySource: OwnerLevelPoints(
                    actions: 1,
                    ads: 1,
                    cards: 1,
                    partners: 1,
                    trading: 1
                ),
                resetsAt: "resets_at"
            )),
            logoUrl: Nullable<String>.value("logo_url"),
            merchantOfRecord: Nullable<AccountMerchantOfRecord>.value(AccountMerchantOfRecord.whop),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            negativeBalanceLiability: Nullable<AccountNegativeBalanceLiability>.value(AccountNegativeBalanceLiability.whop),
            onboardingType: Nullable<AccountOnboardingType>.value(AccountOnboardingType.platform),
            opengraphImageUrl: Nullable<String>.value("opengraph_image_url"),
            opengraphImageVariant: Nullable<AccountOpengraphImageVariant>.value(AccountOpengraphImageVariant.white),
            orchestrationEnabled: true,
            otherBusinessDescription: Nullable<String>.value("other_business_description"),
            otherIndustryDescription: Nullable<String>.value("other_industry_description"),
            owner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            parentAccount: Nullable<AccountParent>.value(AccountParent(
                fees: Optional([
                    "fees": AccountParentFeesValue(
                        fixedFeeUsd: 1.1,
                        percentageFee: 1.1
                    )
                ]),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            partner: Optional(Nullable<AccountPartner>.value(AccountPartner(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                email: Nullable<String>.value("email"),
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                    id: "id",
                    title: "title"
                )),
                username: "username",
                whopPartnerVerifiedAt: Nullable<String>.value("whop_partner_verified_at")
            ))),
            paymentControls: Nullable<AccountPaymentControls>.value(AccountPaymentControls(
                checkoutLimit: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl(
                    locked: true,
                    thresholdUsd: Nullable<Double>.value(1.1)
                ),
                disputeAlertFeeUsd: Nullable<Double>.value(1.1),
                disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                    enrolled: true,
                    status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
                )),
                enforce3Ds: true,
                financingDisabled: true,
                highRiskProcessingFeePercentage: 1.1,
                paymentMethodWarnings: [
                    [
                        "payment_method_warnings": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    [
                        "payment_method_warnings": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                ],
                pendingAutoTopupFeePercentage: 1.1,
                pendingBalanceDelayDays: 1,
                reserve: AccountReserveControl(
                    amount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    holdPeriodDays: 1,
                    percentage: Nullable<Double>.value(1.1),
                    setBy: AccountReserveControlSetBy.whop
                ),
                resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl(
                    cardThresholdUsd: Nullable<Double>.value(1.1),
                    financingThresholdUsd: Nullable<Double>.value(1.1),
                    locked: true,
                    message: Nullable<String>.value("message"),
                    paypalThresholdUsd: Nullable<Double>.value(1.1)
                ),
                restrictedPaymentMethods: [
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa,
                    AccountPaymentControlsRestrictedPaymentMethodsItem.cardVisa
                ],
                undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>.value(AccountPaymentControlsUndatedPendingReason.kycIncomplete),
                withdrawalSchedule: AccountWithdrawalScheduleControl(
                    day: Nullable<Int>.value(1),
                    frequency: AccountWithdrawalScheduleControlFrequency.manual,
                    nextPayoutDate: Nullable<String>.value("next_payout_date")
                )
            )),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            platformCredits: [
                Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            ],
            privacyPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            productTaxCode: Nullable<[String: JSONValue]>.value([
                "product_tax_code": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            publishedReviewsCount: 1,
            recommendedActions: Nullable<[AccountRecommendedAction]>.value([
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                ),
                AccountRecommendedAction(
                    action: AccountRecommendedActionAction.themeBusiness,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: "cta",
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    impactScore: Nullable<Int>.value(1),
                    reasoning: Nullable<String>.value("reasoning"),
                    status: AccountRecommendedActionStatus.optional,
                    title: "title"
                )
            ]),
            reports: Optional(TeamReports(
                directCount: 1,
                totalCount: 1
            )),
            require2Fa: true,
            requiredActions: Nullable<[AccountRequiredAction]>.value([
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: Nullable<String>.value("cta"),
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    status: AccountRequiredActionStatus.required,
                    title: "title"
                ),
                AccountRequiredAction(
                    action: AccountRequiredActionAction.depositFunds,
                    blockedCapabilities: [
                        "blocked_capabilities",
                        "blocked_capabilities"
                    ],
                    cta: Nullable<String>.value("cta"),
                    ctaLabel: "cta_label",
                    description: "description",
                    iconUrl: Nullable<String>.value("icon_url"),
                    status: AccountRequiredActionStatus.required,
                    title: "title"
                )
            ]),
            returnPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            rewards: Optional([
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationProgress: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                ),
                AccountPartnerReward(
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationProgress: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    qualificationType: AccountPartnerRewardQualificationType.sales,
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    status: AccountPartnerRewardStatus.inProgress
                )
            ]),
            route: "route",
            sendCustomerEmails: true,
            shippingPolicy: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            showJoinedWhops: true,
            showReviewsDtc: true,
            showUserDirectory: true,
            socialLinks: [
                AccountSocialLink(
                    id: "id",
                    title: Nullable<String>.value("title"),
                    url: "url",
                    website: AccountSocialLinkWebsite.x
                ),
                AccountSocialLink(
                    id: "id",
                    title: Nullable<String>.value("title"),
                    url: "url",
                    website: AccountSocialLinkWebsite.x
                )
            ],
            statementDescriptor: Nullable<String>.value("statement_descriptor"),
            status: Nullable<String>.value("status"),
            statusReason: Nullable<String>.value("status_reason"),
            storePageConfig: AccountStorePageConfig(
                accentColor: Nullable<AccountStorePageConfigAccentColor>.value(AccountStorePageConfigAccentColor.ruby),
                layout: Nullable<AccountStorePageConfigLayout>.value(AccountStorePageConfigLayout.featured),
                profileVariant: Nullable<AccountStorePageConfigProfileVariant>.value(AccountStorePageConfigProfileVariant.personal),
                whopAffiliateLink: true
            ),
            targetAudience: Nullable<String>.value("target_audience"),
            taxCollectionEnabledStates: [
                "tax_collection_enabled_states",
                "tax_collection_enabled_states"
            ],
            taxIdentifiers: [
                AccountTaxIdentifier(
                    id: "id",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "tax_id_value",
                    validation: AccountTaxValidation(
                        reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                        status: AccountTaxValidationStatus.unverified
                    )
                ),
                AccountTaxIdentifier(
                    id: "id",
                    taxIdType: AccountTaxIdentifierTaxIdType.adNrt,
                    taxIdValue: "tax_id_value",
                    validation: AccountTaxValidation(
                        reason: Nullable<AccountTaxValidationReason>.value(AccountTaxValidationReason.invalidFormat),
                        status: AccountTaxValidationStatus.unverified
                    )
                )
            ],
            taxRemittedBy: Nullable<AccountTaxRemittedBy>.value(AccountTaxRemittedBy.whop),
            taxType: Nullable<AccountTaxType>.value(AccountTaxType.inclusive),
            termsOfService: Nullable<File>.value(File(
                blurhash: Nullable<String>.value("blurhash"),
                contentType: Nullable<String>.value("content_type"),
                createdAt: "created_at",
                durationSeconds: Nullable<Double>.value(1.1),
                filename: Nullable<String>.value("filename"),
                height: Nullable<Int>.value(1),
                id: "id",
                multipartChunkSize: Optional(Nullable<Int>.value(1)),
                multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    ),
                    FileMultipartUrl(
                        partNumber: 1,
                        url: "url"
                    )
                ])),
                object: "object",
                optimizedUrl: Nullable<String>.value("optimized_url"),
                removedByModeration: true,
                size: Nullable<Int>.value(1),
                uploadHeaders: Optional([
                    "upload_headers": JSONValue.object(
                        [
                            "key": JSONValue.string("value")
                        ]
                    )
                ]),
                uploadStatus: FileUploadStatus.pending,
                uploadUrl: Optional(Nullable<String>.value("upload_url")),
                url: Nullable<String>.value("url"),
                visibility: FileVisibility.public,
                waveformUrl: Nullable<String>.value("waveform_url"),
                width: Nullable<Int>.value(1)
            )),
            threeDsLevel: Nullable<AccountThreeDsLevel>.value(AccountThreeDsLevel.mandateChallenge),
            title: "title",
            totalEarnedUsd: Nullable<Double>.value(1.1),
            totalUsd: Nullable<String>.value("total_usd"),
            trading: Nullable<TradingAccount>.value(TradingAccount(
                accountId: Nullable<String>.value("account_id"),
                hyperliquid: Nullable<TradingHyperliquidAccount>.value(TradingHyperliquidAccount(
                    address: "address",
                    depositable: Nullable<String>.value("depositable"),
                    marginSummary: Nullable<TradingMarginSummary>.value(TradingMarginSummary(
                        accountValue: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        totalMarginUsed: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        totalPositionNotional: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        withdrawable: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )
                    )),
                    positions: Nullable<[TradingPosition]>.value([
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            hyperliquid: .null,
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        ),
                        TradingPosition(
                            entryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            hyperliquid: .null,
                            id: "id",
                            market: "market",
                            object: TradingPositionObject.tradingPosition,
                            positionValue: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            side: TradingPositionSide.long,
                            size: "size",
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        )
                    ]),
                    websocketSubscriptions: [
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        ),
                        TradingWebsocketSubscription(
                            channel: TradingWebsocketSubscriptionChannel.clearinghouseState,
                            message: "message"
                        )
                    ],
                    websocketUrl: "websocket_url"
                )),
                id: "id",
                object: TradingAccountObject.tradingAccount,
                provider: TradingAccountProvider.hyperliquid,
                spot: Nullable<TradingSpotAccount>.value(TradingSpotAccount(
                    holdings: [
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            costBasis: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                        ),
                        TradingSpotHolding(
                            averageEntryPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            costBasis: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            market: "market",
                            realizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnl: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            unrealizedPnlPercentage: Nullable<Double>.value(1.1)
                        )
                    ]
                )),
                userId: Nullable<String>.value("user_id")
            )),
            useLogoAsOpengraphImageFallback: true,
            verification: [
                "verification": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            volumeL30DUsd: Nullable<Double>.value(1.1),
            volumeUsd: Nullable<Double>.value(1.1),
            wallet: Nullable<AccountWallet>.value(AccountWallet(
                address: "address",
                id: "id",
                network: AccountWalletNetwork.solana
            )),
            website: Nullable<String>.value("website"),
            whopPartnerEnabledAt: Optional(Nullable<String>.value("whop_partner_enabled_at"))
        )
        let response = try await client.accounts.suspend(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func transferOwnership1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "success": true
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TransferOwnershipAccountsResponse(
            success: true
        )
        let response = try await client.accounts.transferOwnership(
            id: "id",
            request: .init(identifier: "marcus@shinetime.example"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func transferOwnership2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "success": true
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TransferOwnershipAccountsResponse(
            success: true
        )
        let response = try await client.accounts.transferOwnership(
            id: "id",
            request: .init(identifier: "identifier"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}