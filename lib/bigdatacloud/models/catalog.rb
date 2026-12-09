# frozen_string_literal: true

require "json"

# Response schemas for the 26 keyed endpoints.
# Generated from endpoints.json (name and type only). Do not edit by hand;
# update it when endpoints.json changes.
module BigDataCloud
  module Models
    module Catalog
      RAW = <<'END_CATALOG'
{
  "asn-info": [
    {
      "name": "asn",
      "type": "string"
    },
    {
      "name": "asnNumeric",
      "type": "integer"
    },
    {
      "name": "organisation",
      "type": "string"
    },
    {
      "name": "name",
      "type": "string"
    },
    {
      "name": "registry",
      "type": "string"
    },
    {
      "name": "registeredCountry",
      "type": "string"
    },
    {
      "name": "registeredCountryName",
      "type": "string"
    },
    {
      "name": "registrationDate",
      "type": "string"
    },
    {
      "name": "registrationLastChange",
      "type": "string"
    },
    {
      "name": "totalIpv4Addresses",
      "type": "integer"
    },
    {
      "name": "totalIpv4Prefixes",
      "type": "integer"
    },
    {
      "name": "totalIpv4BogonPrefixes",
      "type": "integer"
    },
    {
      "name": "totalIpv6Prefixes",
      "type": "integer"
    },
    {
      "name": "totalIpv6BogonPrefixes",
      "type": "integer"
    },
    {
      "name": "rank",
      "type": "integer"
    },
    {
      "name": "rankText",
      "type": "string"
    }
  ],
  "country-by-ip": [
    {
      "name": "ip",
      "type": "string"
    },
    {
      "name": "localityLanguageRequested",
      "type": "string"
    },
    {
      "name": "isReachableGlobally",
      "type": "boolean"
    },
    {
      "name": "country",
      "type": "object",
      "fields": [
        {
          "name": "isoAlpha2",
          "type": "string"
        },
        {
          "name": "isoAlpha3",
          "type": "string"
        },
        {
          "name": "m49Code",
          "type": "integer"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "isoName",
          "type": "string"
        },
        {
          "name": "isoNameFull",
          "type": "string"
        },
        {
          "name": "isoAdminLanguages",
          "type": "array",
          "fields": [
            {
              "name": "isoAlpha3",
              "type": "string"
            },
            {
              "name": "isoAlpha2",
              "type": "string"
            },
            {
              "name": "isoName",
              "type": "string"
            },
            {
              "name": "nativeName",
              "type": "string"
            }
          ]
        },
        {
          "name": "unRegion",
          "type": "string"
        },
        {
          "name": "currency",
          "type": "object",
          "fields": [
            {
              "name": "numericCode",
              "type": "integer"
            },
            {
              "name": "code",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "minorUnits",
              "type": "integer"
            }
          ]
        },
        {
          "name": "wbRegion",
          "type": "object",
          "fields": [
            {
              "name": "id",
              "type": "string"
            },
            {
              "name": "iso2Code",
              "type": "string"
            },
            {
              "name": "value",
              "type": "string"
            }
          ]
        },
        {
          "name": "wbIncomeLevel",
          "type": "object",
          "fields": [
            {
              "name": "id",
              "type": "string"
            },
            {
              "name": "iso2Code",
              "type": "string"
            },
            {
              "name": "value",
              "type": "string"
            }
          ]
        },
        {
          "name": "callingCode",
          "type": "string"
        },
        {
          "name": "countryFlagEmoji",
          "type": "string"
        },
        {
          "name": "wikidataId",
          "type": "string"
        },
        {
          "name": "geonameId",
          "type": "integer"
        },
        {
          "name": "isIndependent",
          "type": "boolean"
        }
      ]
    },
    {
      "name": "lastUpdated",
      "type": "string"
    }
  ],
  "country-info": [
    {
      "name": "isoAlpha2",
      "type": "string"
    },
    {
      "name": "isoAlpha3",
      "type": "string"
    },
    {
      "name": "m49Code",
      "type": "integer"
    },
    {
      "name": "name",
      "type": "string"
    },
    {
      "name": "isoName",
      "type": "string"
    },
    {
      "name": "isoNameFull",
      "type": "string"
    },
    {
      "name": "isoAdminLanguages",
      "type": "array",
      "fields": [
        {
          "name": "isoAlpha3",
          "type": "string"
        },
        {
          "name": "isoAlpha2",
          "type": "string"
        },
        {
          "name": "isoName",
          "type": "string"
        },
        {
          "name": "nativeName",
          "type": "string"
        }
      ]
    },
    {
      "name": "unRegion",
      "type": "string"
    },
    {
      "name": "currency",
      "type": "object",
      "fields": [
        {
          "name": "numericCode",
          "type": "integer"
        },
        {
          "name": "code",
          "type": "string"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "minorUnits",
          "type": "integer"
        }
      ]
    },
    {
      "name": "wbRegion",
      "type": "object",
      "fields": [
        {
          "name": "id",
          "type": "string"
        },
        {
          "name": "iso2Code",
          "type": "string"
        },
        {
          "name": "value",
          "type": "string"
        }
      ]
    },
    {
      "name": "wbIncomeLevel",
      "type": "object",
      "fields": [
        {
          "name": "id",
          "type": "string"
        },
        {
          "name": "iso2Code",
          "type": "string"
        },
        {
          "name": "value",
          "type": "string"
        }
      ]
    },
    {
      "name": "callingCode",
      "type": "string"
    },
    {
      "name": "countryFlagEmoji",
      "type": "string"
    },
    {
      "name": "wikidataId",
      "type": "string"
    },
    {
      "name": "geonameId",
      "type": "integer"
    },
    {
      "name": "isIndependent",
      "type": "boolean"
    }
  ],
  "hazard-report": [
    {
      "name": "isKnownAsTorServer",
      "type": "boolean"
    },
    {
      "name": "isKnownAsVpn",
      "type": "boolean"
    },
    {
      "name": "isKnownAsProxy",
      "type": "boolean"
    },
    {
      "name": "isSpamhausDrop",
      "type": "boolean"
    },
    {
      "name": "isSpamhausEdrop",
      "type": "boolean"
    },
    {
      "name": "isSpamhausAsnDrop",
      "type": "boolean"
    },
    {
      "name": "isBlacklistedUceprotect",
      "type": "boolean"
    },
    {
      "name": "isBlacklistedBlocklistDe",
      "type": "boolean"
    },
    {
      "name": "isKnownAsMailServer",
      "type": "boolean"
    },
    {
      "name": "mailServerDomain",
      "type": "string"
    },
    {
      "name": "isKnownAsPublicRouter",
      "type": "boolean"
    },
    {
      "name": "isBogon",
      "type": "boolean"
    },
    {
      "name": "isUnreachable",
      "type": "boolean"
    },
    {
      "name": "hostingLikelihood",
      "type": "integer"
    },
    {
      "name": "isHostingAsn",
      "type": "boolean"
    },
    {
      "name": "isCellular",
      "type": "boolean"
    },
    {
      "name": "iCloudPrivateRelay",
      "type": "boolean"
    },
    {
      "name": "isAnycast",
      "type": "boolean"
    }
  ],
  "ip-geolocation": [
    {
      "name": "ip",
      "type": "string"
    },
    {
      "name": "localityLanguageRequested",
      "type": "string"
    },
    {
      "name": "isReachableGlobally",
      "type": "boolean"
    },
    {
      "name": "country",
      "type": "object",
      "fields": [
        {
          "name": "isoAlpha2",
          "type": "string"
        },
        {
          "name": "isoAlpha3",
          "type": "string"
        },
        {
          "name": "m49Code",
          "type": "integer"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "isoName",
          "type": "string"
        },
        {
          "name": "isoNameFull",
          "type": "string"
        },
        {
          "name": "isoAdminLanguages",
          "type": "array",
          "fields": [
            {
              "name": "isoAlpha3",
              "type": "string"
            },
            {
              "name": "isoAlpha2",
              "type": "string"
            },
            {
              "name": "isoName",
              "type": "string"
            },
            {
              "name": "nativeName",
              "type": "string"
            }
          ]
        },
        {
          "name": "unRegion",
          "type": "string"
        },
        {
          "name": "currency",
          "type": "object",
          "fields": [
            {
              "name": "numericCode",
              "type": "integer"
            },
            {
              "name": "code",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "minorUnits",
              "type": "integer"
            }
          ]
        },
        {
          "name": "wbRegion",
          "type": "object",
          "fields": [
            {
              "name": "id",
              "type": "string"
            },
            {
              "name": "iso2Code",
              "type": "string"
            },
            {
              "name": "value",
              "type": "string"
            }
          ]
        },
        {
          "name": "wbIncomeLevel",
          "type": "object",
          "fields": [
            {
              "name": "id",
              "type": "string"
            },
            {
              "name": "iso2Code",
              "type": "string"
            },
            {
              "name": "value",
              "type": "string"
            }
          ]
        },
        {
          "name": "callingCode",
          "type": "string"
        },
        {
          "name": "countryFlagEmoji",
          "type": "string"
        },
        {
          "name": "wikidataId",
          "type": "string"
        },
        {
          "name": "geonameId",
          "type": "integer"
        },
        {
          "name": "isIndependent",
          "type": "boolean"
        }
      ]
    },
    {
      "name": "location",
      "type": "object",
      "fields": [
        {
          "name": "principalSubdivision",
          "type": "string"
        },
        {
          "name": "isoPrincipalSubdivision",
          "type": "string"
        },
        {
          "name": "isoPrincipalSubdivisionCode",
          "type": "string"
        },
        {
          "name": "continent",
          "type": "string"
        },
        {
          "name": "continentCode",
          "type": "string"
        },
        {
          "name": "city",
          "type": "string"
        },
        {
          "name": "localityName",
          "type": "string"
        },
        {
          "name": "postcode",
          "type": "string"
        },
        {
          "name": "latitude",
          "type": "number"
        },
        {
          "name": "longitude",
          "type": "number"
        },
        {
          "name": "plusCode",
          "type": "string"
        },
        {
          "name": "fips",
          "type": "object",
          "fields": [
            {
              "name": "state",
              "type": "string"
            },
            {
              "name": "county",
              "type": "string"
            },
            {
              "name": "countySubdivision",
              "type": "string"
            },
            {
              "name": "place",
              "type": "string"
            }
          ]
        },
        {
          "name": "csdCode",
          "type": "string"
        },
        {
          "name": "timeZone",
          "type": "object",
          "fields": [
            {
              "name": "ianaTimeId",
              "type": "string"
            },
            {
              "name": "displayName",
              "type": "string"
            },
            {
              "name": "effectiveTimeZoneFull",
              "type": "string"
            },
            {
              "name": "effectiveTimeZoneShort",
              "type": "string"
            },
            {
              "name": "utcOffsetSeconds",
              "type": "integer"
            },
            {
              "name": "utcOffset",
              "type": "string"
            },
            {
              "name": "isDaylightSavingTime",
              "type": "boolean"
            },
            {
              "name": "localTime",
              "type": "string"
            },
            {
              "name": "utcTime",
              "type": "string"
            }
          ]
        },
        {
          "name": "localityInfo",
          "type": "object",
          "fields": [
            {
              "name": "administrative",
              "type": "array",
              "fields": [
                {
                  "name": "name",
                  "type": "string"
                },
                {
                  "name": "description",
                  "type": "string"
                },
                {
                  "name": "isoName",
                  "type": "string"
                },
                {
                  "name": "order",
                  "type": "integer"
                },
                {
                  "name": "adminLevel",
                  "type": "integer"
                },
                {
                  "name": "isoCode",
                  "type": "string"
                },
                {
                  "name": "wikidataId",
                  "type": "string"
                },
                {
                  "name": "geonameId",
                  "type": "integer"
                },
                {
                  "name": "chinaAdminCode",
                  "type": "string"
                }
              ]
            },
            {
              "name": "informative",
              "type": "array",
              "fields": [
                {
                  "name": "name",
                  "type": "string"
                },
                {
                  "name": "description",
                  "type": "string"
                },
                {
                  "name": "isoName",
                  "type": "string"
                },
                {
                  "name": "order",
                  "type": "integer"
                },
                {
                  "name": "adminLevel",
                  "type": "integer"
                },
                {
                  "name": "isoCode",
                  "type": "string"
                },
                {
                  "name": "wikidataId",
                  "type": "string"
                },
                {
                  "name": "geonameId",
                  "type": "integer"
                },
                {
                  "name": "chinaAdminCode",
                  "type": "string"
                }
              ]
            }
          ]
        }
      ]
    },
    {
      "name": "lastUpdated",
      "type": "string"
    },
    {
      "name": "network",
      "type": "object",
      "fields": [
        {
          "name": "registry",
          "type": "string"
        },
        {
          "name": "registryStatus",
          "type": "string"
        },
        {
          "name": "registeredCountry",
          "type": "string"
        },
        {
          "name": "registeredCountryName",
          "type": "string"
        },
        {
          "name": "organisation",
          "type": "string"
        },
        {
          "name": "isReachableGlobally",
          "type": "boolean"
        },
        {
          "name": "isBogon",
          "type": "boolean"
        },
        {
          "name": "bgpPrefix",
          "type": "string"
        },
        {
          "name": "bgpPrefixNetworkAddress",
          "type": "string"
        },
        {
          "name": "bgpPrefixLastAddress",
          "type": "string"
        },
        {
          "name": "totalAddresses",
          "type": "integer"
        },
        {
          "name": "carriers",
          "type": "array",
          "fields": [
            {
              "name": "asn",
              "type": "string"
            },
            {
              "name": "asnNumeric",
              "type": "integer"
            },
            {
              "name": "organisation",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "registry",
              "type": "string"
            },
            {
              "name": "registeredCountry",
              "type": "string"
            },
            {
              "name": "registeredCountryName",
              "type": "string"
            },
            {
              "name": "registrationDate",
              "type": "string"
            },
            {
              "name": "registrationLastChange",
              "type": "string"
            },
            {
              "name": "totalIpv4Addresses",
              "type": "integer"
            },
            {
              "name": "totalIpv4Prefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv4BogonPrefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv6Prefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv6BogonPrefixes",
              "type": "integer"
            },
            {
              "name": "rank",
              "type": "integer"
            },
            {
              "name": "rankText",
              "type": "string"
            }
          ]
        },
        {
          "name": "viaCarriers",
          "type": "array",
          "fields": [
            {
              "name": "asn",
              "type": "string"
            },
            {
              "name": "asnNumeric",
              "type": "integer"
            },
            {
              "name": "organisation",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "registry",
              "type": "string"
            },
            {
              "name": "registeredCountry",
              "type": "string"
            },
            {
              "name": "registeredCountryName",
              "type": "string"
            },
            {
              "name": "totalIpv4Addresses",
              "type": "integer"
            },
            {
              "name": "rank",
              "type": "integer"
            },
            {
              "name": "rankText",
              "type": "string"
            }
          ]
        }
      ]
    }
  ],
  "ip-geolocation-full": [
    {
      "name": "ip",
      "type": "string"
    },
    {
      "name": "localityLanguageRequested",
      "type": "string"
    },
    {
      "name": "isReachableGlobally",
      "type": "boolean"
    },
    {
      "name": "country",
      "type": "object",
      "fields": [
        {
          "name": "isoAlpha2",
          "type": "string"
        },
        {
          "name": "isoAlpha3",
          "type": "string"
        },
        {
          "name": "m49Code",
          "type": "integer"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "isoName",
          "type": "string"
        },
        {
          "name": "isoNameFull",
          "type": "string"
        },
        {
          "name": "isoAdminLanguages",
          "type": "array",
          "fields": [
            {
              "name": "isoAlpha3",
              "type": "string"
            },
            {
              "name": "isoAlpha2",
              "type": "string"
            },
            {
              "name": "isoName",
              "type": "string"
            },
            {
              "name": "nativeName",
              "type": "string"
            }
          ]
        },
        {
          "name": "unRegion",
          "type": "string"
        },
        {
          "name": "currency",
          "type": "object",
          "fields": [
            {
              "name": "numericCode",
              "type": "integer"
            },
            {
              "name": "code",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "minorUnits",
              "type": "integer"
            }
          ]
        },
        {
          "name": "wbRegion",
          "type": "object",
          "fields": [
            {
              "name": "id",
              "type": "string"
            },
            {
              "name": "iso2Code",
              "type": "string"
            },
            {
              "name": "value",
              "type": "string"
            }
          ]
        },
        {
          "name": "wbIncomeLevel",
          "type": "object",
          "fields": [
            {
              "name": "id",
              "type": "string"
            },
            {
              "name": "iso2Code",
              "type": "string"
            },
            {
              "name": "value",
              "type": "string"
            }
          ]
        },
        {
          "name": "callingCode",
          "type": "string"
        },
        {
          "name": "countryFlagEmoji",
          "type": "string"
        },
        {
          "name": "wikidataId",
          "type": "string"
        },
        {
          "name": "geonameId",
          "type": "integer"
        },
        {
          "name": "isIndependent",
          "type": "boolean"
        }
      ]
    },
    {
      "name": "location",
      "type": "object",
      "fields": [
        {
          "name": "principalSubdivision",
          "type": "string"
        },
        {
          "name": "isoPrincipalSubdivision",
          "type": "string"
        },
        {
          "name": "isoPrincipalSubdivisionCode",
          "type": "string"
        },
        {
          "name": "continent",
          "type": "string"
        },
        {
          "name": "continentCode",
          "type": "string"
        },
        {
          "name": "city",
          "type": "string"
        },
        {
          "name": "localityName",
          "type": "string"
        },
        {
          "name": "postcode",
          "type": "string"
        },
        {
          "name": "latitude",
          "type": "number"
        },
        {
          "name": "longitude",
          "type": "number"
        },
        {
          "name": "plusCode",
          "type": "string"
        },
        {
          "name": "fips",
          "type": "object",
          "fields": [
            {
              "name": "state",
              "type": "string"
            },
            {
              "name": "county",
              "type": "string"
            },
            {
              "name": "countySubdivision",
              "type": "string"
            },
            {
              "name": "place",
              "type": "string"
            }
          ]
        },
        {
          "name": "csdCode",
          "type": "string"
        },
        {
          "name": "timeZone",
          "type": "object",
          "fields": [
            {
              "name": "ianaTimeId",
              "type": "string"
            },
            {
              "name": "displayName",
              "type": "string"
            },
            {
              "name": "effectiveTimeZoneFull",
              "type": "string"
            },
            {
              "name": "effectiveTimeZoneShort",
              "type": "string"
            },
            {
              "name": "utcOffsetSeconds",
              "type": "integer"
            },
            {
              "name": "utcOffset",
              "type": "string"
            },
            {
              "name": "isDaylightSavingTime",
              "type": "boolean"
            },
            {
              "name": "localTime",
              "type": "string"
            },
            {
              "name": "utcTime",
              "type": "string"
            }
          ]
        },
        {
          "name": "localityInfo",
          "type": "object",
          "fields": [
            {
              "name": "administrative",
              "type": "array",
              "fields": [
                {
                  "name": "name",
                  "type": "string"
                },
                {
                  "name": "description",
                  "type": "string"
                },
                {
                  "name": "isoName",
                  "type": "string"
                },
                {
                  "name": "order",
                  "type": "integer"
                },
                {
                  "name": "adminLevel",
                  "type": "integer"
                },
                {
                  "name": "isoCode",
                  "type": "string"
                },
                {
                  "name": "wikidataId",
                  "type": "string"
                },
                {
                  "name": "geonameId",
                  "type": "integer"
                },
                {
                  "name": "chinaAdminCode",
                  "type": "string"
                }
              ]
            },
            {
              "name": "informative",
              "type": "array",
              "fields": [
                {
                  "name": "name",
                  "type": "string"
                },
                {
                  "name": "description",
                  "type": "string"
                },
                {
                  "name": "isoName",
                  "type": "string"
                },
                {
                  "name": "order",
                  "type": "integer"
                },
                {
                  "name": "adminLevel",
                  "type": "integer"
                },
                {
                  "name": "isoCode",
                  "type": "string"
                },
                {
                  "name": "wikidataId",
                  "type": "string"
                },
                {
                  "name": "geonameId",
                  "type": "integer"
                },
                {
                  "name": "chinaAdminCode",
                  "type": "string"
                }
              ]
            }
          ]
        }
      ]
    },
    {
      "name": "lastUpdated",
      "type": "string"
    },
    {
      "name": "network",
      "type": "object",
      "fields": [
        {
          "name": "registry",
          "type": "string"
        },
        {
          "name": "registryStatus",
          "type": "string"
        },
        {
          "name": "registeredCountry",
          "type": "string"
        },
        {
          "name": "registeredCountryName",
          "type": "string"
        },
        {
          "name": "organisation",
          "type": "string"
        },
        {
          "name": "isReachableGlobally",
          "type": "boolean"
        },
        {
          "name": "isBogon",
          "type": "boolean"
        },
        {
          "name": "bgpPrefix",
          "type": "string"
        },
        {
          "name": "bgpPrefixNetworkAddress",
          "type": "string"
        },
        {
          "name": "bgpPrefixLastAddress",
          "type": "string"
        },
        {
          "name": "totalAddresses",
          "type": "integer"
        },
        {
          "name": "carriers",
          "type": "array",
          "fields": [
            {
              "name": "asn",
              "type": "string"
            },
            {
              "name": "asnNumeric",
              "type": "integer"
            },
            {
              "name": "organisation",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "registry",
              "type": "string"
            },
            {
              "name": "registeredCountry",
              "type": "string"
            },
            {
              "name": "registeredCountryName",
              "type": "string"
            },
            {
              "name": "registrationDate",
              "type": "string"
            },
            {
              "name": "registrationLastChange",
              "type": "string"
            },
            {
              "name": "totalIpv4Addresses",
              "type": "integer"
            },
            {
              "name": "totalIpv4Prefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv4BogonPrefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv6Prefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv6BogonPrefixes",
              "type": "integer"
            },
            {
              "name": "rank",
              "type": "integer"
            },
            {
              "name": "rankText",
              "type": "string"
            }
          ]
        },
        {
          "name": "viaCarriers",
          "type": "array",
          "fields": [
            {
              "name": "asn",
              "type": "string"
            },
            {
              "name": "asnNumeric",
              "type": "integer"
            },
            {
              "name": "organisation",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "registry",
              "type": "string"
            },
            {
              "name": "registeredCountry",
              "type": "string"
            },
            {
              "name": "registeredCountryName",
              "type": "string"
            },
            {
              "name": "totalIpv4Addresses",
              "type": "integer"
            },
            {
              "name": "rank",
              "type": "integer"
            },
            {
              "name": "rankText",
              "type": "string"
            }
          ]
        }
      ]
    },
    {
      "name": "confidence",
      "type": "string"
    },
    {
      "name": "confidenceArea",
      "type": "array",
      "fields": [
        {
          "name": "latitude",
          "type": "number"
        },
        {
          "name": "longitude",
          "type": "number"
        }
      ]
    },
    {
      "name": "securityThreat",
      "type": "string"
    },
    {
      "name": "deploymentExtentKm",
      "type": "integer"
    },
    {
      "name": "hazardReport",
      "type": "object",
      "fields": [
        {
          "name": "isKnownAsTorServer",
          "type": "boolean"
        },
        {
          "name": "isKnownAsVpn",
          "type": "boolean"
        },
        {
          "name": "isKnownAsProxy",
          "type": "boolean"
        },
        {
          "name": "isSpamhausDrop",
          "type": "boolean"
        },
        {
          "name": "isSpamhausEdrop",
          "type": "boolean"
        },
        {
          "name": "isSpamhausAsnDrop",
          "type": "boolean"
        },
        {
          "name": "isBlacklistedUceprotect",
          "type": "boolean"
        },
        {
          "name": "isBlacklistedBlocklistDe",
          "type": "boolean"
        },
        {
          "name": "isKnownAsMailServer",
          "type": "boolean"
        },
        {
          "name": "mailServerDomain",
          "type": "string"
        },
        {
          "name": "isKnownAsPublicRouter",
          "type": "boolean"
        },
        {
          "name": "isBogon",
          "type": "boolean"
        },
        {
          "name": "isUnreachable",
          "type": "boolean"
        },
        {
          "name": "hostingLikelihood",
          "type": "integer"
        },
        {
          "name": "isHostingAsn",
          "type": "boolean"
        },
        {
          "name": "isCellular",
          "type": "boolean"
        },
        {
          "name": "iCloudPrivateRelay",
          "type": "boolean"
        },
        {
          "name": "isAnycast",
          "type": "boolean"
        }
      ]
    }
  ],
  "ip-geolocation-with-confidence": [
    {
      "name": "ip",
      "type": "string"
    },
    {
      "name": "localityLanguageRequested",
      "type": "string"
    },
    {
      "name": "isReachableGlobally",
      "type": "boolean"
    },
    {
      "name": "country",
      "type": "object",
      "fields": [
        {
          "name": "isoAlpha2",
          "type": "string"
        },
        {
          "name": "isoAlpha3",
          "type": "string"
        },
        {
          "name": "m49Code",
          "type": "integer"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "isoName",
          "type": "string"
        },
        {
          "name": "isoNameFull",
          "type": "string"
        },
        {
          "name": "isoAdminLanguages",
          "type": "array",
          "fields": [
            {
              "name": "isoAlpha3",
              "type": "string"
            },
            {
              "name": "isoAlpha2",
              "type": "string"
            },
            {
              "name": "isoName",
              "type": "string"
            },
            {
              "name": "nativeName",
              "type": "string"
            }
          ]
        },
        {
          "name": "unRegion",
          "type": "string"
        },
        {
          "name": "currency",
          "type": "object",
          "fields": [
            {
              "name": "numericCode",
              "type": "integer"
            },
            {
              "name": "code",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "minorUnits",
              "type": "integer"
            }
          ]
        },
        {
          "name": "wbRegion",
          "type": "object",
          "fields": [
            {
              "name": "id",
              "type": "string"
            },
            {
              "name": "iso2Code",
              "type": "string"
            },
            {
              "name": "value",
              "type": "string"
            }
          ]
        },
        {
          "name": "wbIncomeLevel",
          "type": "object",
          "fields": [
            {
              "name": "id",
              "type": "string"
            },
            {
              "name": "iso2Code",
              "type": "string"
            },
            {
              "name": "value",
              "type": "string"
            }
          ]
        },
        {
          "name": "callingCode",
          "type": "string"
        },
        {
          "name": "countryFlagEmoji",
          "type": "string"
        },
        {
          "name": "wikidataId",
          "type": "string"
        },
        {
          "name": "geonameId",
          "type": "integer"
        },
        {
          "name": "isIndependent",
          "type": "boolean"
        }
      ]
    },
    {
      "name": "location",
      "type": "object",
      "fields": [
        {
          "name": "principalSubdivision",
          "type": "string"
        },
        {
          "name": "isoPrincipalSubdivision",
          "type": "string"
        },
        {
          "name": "isoPrincipalSubdivisionCode",
          "type": "string"
        },
        {
          "name": "continent",
          "type": "string"
        },
        {
          "name": "continentCode",
          "type": "string"
        },
        {
          "name": "city",
          "type": "string"
        },
        {
          "name": "localityName",
          "type": "string"
        },
        {
          "name": "postcode",
          "type": "string"
        },
        {
          "name": "latitude",
          "type": "number"
        },
        {
          "name": "longitude",
          "type": "number"
        },
        {
          "name": "plusCode",
          "type": "string"
        },
        {
          "name": "fips",
          "type": "object",
          "fields": [
            {
              "name": "state",
              "type": "string"
            },
            {
              "name": "county",
              "type": "string"
            },
            {
              "name": "countySubdivision",
              "type": "string"
            },
            {
              "name": "place",
              "type": "string"
            }
          ]
        },
        {
          "name": "csdCode",
          "type": "string"
        },
        {
          "name": "timeZone",
          "type": "object",
          "fields": [
            {
              "name": "ianaTimeId",
              "type": "string"
            },
            {
              "name": "displayName",
              "type": "string"
            },
            {
              "name": "effectiveTimeZoneFull",
              "type": "string"
            },
            {
              "name": "effectiveTimeZoneShort",
              "type": "string"
            },
            {
              "name": "utcOffsetSeconds",
              "type": "integer"
            },
            {
              "name": "utcOffset",
              "type": "string"
            },
            {
              "name": "isDaylightSavingTime",
              "type": "boolean"
            },
            {
              "name": "localTime",
              "type": "string"
            },
            {
              "name": "utcTime",
              "type": "string"
            }
          ]
        },
        {
          "name": "localityInfo",
          "type": "object",
          "fields": [
            {
              "name": "administrative",
              "type": "array",
              "fields": [
                {
                  "name": "name",
                  "type": "string"
                },
                {
                  "name": "description",
                  "type": "string"
                },
                {
                  "name": "isoName",
                  "type": "string"
                },
                {
                  "name": "order",
                  "type": "integer"
                },
                {
                  "name": "adminLevel",
                  "type": "integer"
                },
                {
                  "name": "isoCode",
                  "type": "string"
                },
                {
                  "name": "wikidataId",
                  "type": "string"
                },
                {
                  "name": "geonameId",
                  "type": "integer"
                },
                {
                  "name": "chinaAdminCode",
                  "type": "string"
                }
              ]
            },
            {
              "name": "informative",
              "type": "array",
              "fields": [
                {
                  "name": "name",
                  "type": "string"
                },
                {
                  "name": "description",
                  "type": "string"
                },
                {
                  "name": "isoName",
                  "type": "string"
                },
                {
                  "name": "order",
                  "type": "integer"
                },
                {
                  "name": "adminLevel",
                  "type": "integer"
                },
                {
                  "name": "isoCode",
                  "type": "string"
                },
                {
                  "name": "wikidataId",
                  "type": "string"
                },
                {
                  "name": "geonameId",
                  "type": "integer"
                },
                {
                  "name": "chinaAdminCode",
                  "type": "string"
                }
              ]
            }
          ]
        }
      ]
    },
    {
      "name": "lastUpdated",
      "type": "string"
    },
    {
      "name": "network",
      "type": "object",
      "fields": [
        {
          "name": "registry",
          "type": "string"
        },
        {
          "name": "registryStatus",
          "type": "string"
        },
        {
          "name": "registeredCountry",
          "type": "string"
        },
        {
          "name": "registeredCountryName",
          "type": "string"
        },
        {
          "name": "organisation",
          "type": "string"
        },
        {
          "name": "isReachableGlobally",
          "type": "boolean"
        },
        {
          "name": "isBogon",
          "type": "boolean"
        },
        {
          "name": "bgpPrefix",
          "type": "string"
        },
        {
          "name": "bgpPrefixNetworkAddress",
          "type": "string"
        },
        {
          "name": "bgpPrefixLastAddress",
          "type": "string"
        },
        {
          "name": "totalAddresses",
          "type": "integer"
        },
        {
          "name": "carriers",
          "type": "array",
          "fields": [
            {
              "name": "asn",
              "type": "string"
            },
            {
              "name": "asnNumeric",
              "type": "integer"
            },
            {
              "name": "organisation",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "registry",
              "type": "string"
            },
            {
              "name": "registeredCountry",
              "type": "string"
            },
            {
              "name": "registeredCountryName",
              "type": "string"
            },
            {
              "name": "registrationDate",
              "type": "string"
            },
            {
              "name": "registrationLastChange",
              "type": "string"
            },
            {
              "name": "totalIpv4Addresses",
              "type": "integer"
            },
            {
              "name": "totalIpv4Prefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv4BogonPrefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv6Prefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv6BogonPrefixes",
              "type": "integer"
            },
            {
              "name": "rank",
              "type": "integer"
            },
            {
              "name": "rankText",
              "type": "string"
            }
          ]
        },
        {
          "name": "viaCarriers",
          "type": "array",
          "fields": [
            {
              "name": "asn",
              "type": "string"
            },
            {
              "name": "asnNumeric",
              "type": "integer"
            },
            {
              "name": "organisation",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "registry",
              "type": "string"
            },
            {
              "name": "registeredCountry",
              "type": "string"
            },
            {
              "name": "registeredCountryName",
              "type": "string"
            },
            {
              "name": "totalIpv4Addresses",
              "type": "integer"
            },
            {
              "name": "rank",
              "type": "integer"
            },
            {
              "name": "rankText",
              "type": "string"
            }
          ]
        }
      ]
    },
    {
      "name": "confidence",
      "type": "string"
    },
    {
      "name": "confidenceArea",
      "type": "array",
      "fields": [
        {
          "name": "latitude",
          "type": "number"
        },
        {
          "name": "longitude",
          "type": "number"
        }
      ]
    },
    {
      "name": "deploymentExtentKm",
      "type": "integer"
    }
  ],
  "network-by-ip": [
    {
      "name": "ip",
      "type": "string"
    },
    {
      "name": "registry",
      "type": "string"
    },
    {
      "name": "registryStatus",
      "type": "string"
    },
    {
      "name": "registeredCountry",
      "type": "string"
    },
    {
      "name": "registeredCountryName",
      "type": "string"
    },
    {
      "name": "organisation",
      "type": "string"
    },
    {
      "name": "isReachableGlobally",
      "type": "boolean"
    },
    {
      "name": "isBogon",
      "type": "boolean"
    },
    {
      "name": "bgpPrefix",
      "type": "string"
    },
    {
      "name": "bgpPrefixNetworkAddress",
      "type": "string"
    },
    {
      "name": "bgpPrefixLastAddress",
      "type": "string"
    },
    {
      "name": "totalAddresses",
      "type": "integer"
    },
    {
      "name": "carriers",
      "type": "array",
      "fields": [
        {
          "name": "asn",
          "type": "string"
        },
        {
          "name": "asnNumeric",
          "type": "integer"
        },
        {
          "name": "organisation",
          "type": "string"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "registry",
          "type": "string"
        },
        {
          "name": "registeredCountry",
          "type": "string"
        },
        {
          "name": "registeredCountryName",
          "type": "string"
        },
        {
          "name": "registrationDate",
          "type": "string"
        },
        {
          "name": "registrationLastChange",
          "type": "string"
        },
        {
          "name": "totalIpv4Addresses",
          "type": "integer"
        },
        {
          "name": "totalIpv4Prefixes",
          "type": "integer"
        },
        {
          "name": "totalIpv4BogonPrefixes",
          "type": "integer"
        },
        {
          "name": "totalIpv6Prefixes",
          "type": "integer"
        },
        {
          "name": "totalIpv6BogonPrefixes",
          "type": "integer"
        },
        {
          "name": "rank",
          "type": "integer"
        },
        {
          "name": "rankText",
          "type": "string"
        }
      ]
    },
    {
      "name": "viaCarriers",
      "type": "array",
      "fields": [
        {
          "name": "asn",
          "type": "string"
        },
        {
          "name": "asnNumeric",
          "type": "integer"
        },
        {
          "name": "organisation",
          "type": "string"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "registry",
          "type": "string"
        },
        {
          "name": "registeredCountry",
          "type": "string"
        },
        {
          "name": "registeredCountryName",
          "type": "string"
        },
        {
          "name": "totalIpv4Addresses",
          "type": "integer"
        },
        {
          "name": "rank",
          "type": "integer"
        },
        {
          "name": "rankText",
          "type": "string"
        }
      ]
    }
  ],
  "timezone-by-ip": [
    {
      "name": "ianaTimeId",
      "type": "string"
    },
    {
      "name": "displayName",
      "type": "string"
    },
    {
      "name": "effectiveTimeZoneFull",
      "type": "string"
    },
    {
      "name": "effectiveTimeZoneShort",
      "type": "string"
    },
    {
      "name": "utcOffsetSeconds",
      "type": "integer"
    },
    {
      "name": "utcOffset",
      "type": "string"
    },
    {
      "name": "isDaylightSavingTime",
      "type": "boolean"
    },
    {
      "name": "localTime",
      "type": "string"
    },
    {
      "name": "utcTime",
      "type": "string"
    }
  ],
  "timezone-info": [
    {
      "name": "ianaTimeId",
      "type": "string"
    },
    {
      "name": "displayName",
      "type": "string"
    },
    {
      "name": "effectiveTimeZoneFull",
      "type": "string"
    },
    {
      "name": "effectiveTimeZoneShort",
      "type": "string"
    },
    {
      "name": "utcOffsetSeconds",
      "type": "integer"
    },
    {
      "name": "utcOffset",
      "type": "string"
    },
    {
      "name": "isDaylightSavingTime",
      "type": "boolean"
    },
    {
      "name": "localTime",
      "type": "string"
    },
    {
      "name": "utcTime",
      "type": "string"
    }
  ],
  "user-agent-info": [
    {
      "name": "device",
      "type": "string"
    },
    {
      "name": "os",
      "type": "string"
    },
    {
      "name": "userAgent",
      "type": "string"
    },
    {
      "name": "family",
      "type": "string"
    },
    {
      "name": "versionMajor",
      "type": "string"
    },
    {
      "name": "versionMinor",
      "type": "string"
    },
    {
      "name": "versionPatch",
      "type": "string"
    },
    {
      "name": "isSpider",
      "type": "boolean"
    },
    {
      "name": "isMobile",
      "type": "boolean"
    },
    {
      "name": "userAgentDisplay",
      "type": "string"
    }
  ],
  "user-risk": [
    {
      "name": "risk",
      "type": "string, enum"
    },
    {
      "name": "description",
      "type": "string"
    }
  ],
  "asn-info-full": [
    {
      "name": "asn",
      "type": "string"
    },
    {
      "name": "asnNumeric",
      "type": "integer"
    },
    {
      "name": "organisation",
      "type": "string"
    },
    {
      "name": "name",
      "type": "string"
    },
    {
      "name": "registry",
      "type": "string"
    },
    {
      "name": "registeredCountry",
      "type": "string"
    },
    {
      "name": "registeredCountryName",
      "type": "string"
    },
    {
      "name": "registrationDate",
      "type": "string"
    },
    {
      "name": "registrationLastChange",
      "type": "string"
    },
    {
      "name": "totalIpv4Addresses",
      "type": "integer"
    },
    {
      "name": "totalIpv4Prefixes",
      "type": "integer"
    },
    {
      "name": "totalIpv4BogonPrefixes",
      "type": "integer"
    },
    {
      "name": "totalIpv6Prefixes",
      "type": "integer"
    },
    {
      "name": "totalIpv6BogonPrefixes",
      "type": "integer"
    },
    {
      "name": "totalReceivingFrom",
      "type": "integer"
    },
    {
      "name": "rank",
      "type": "integer"
    },
    {
      "name": "receivingFrom",
      "type": "array",
      "fields": [
        {
          "name": "asn",
          "type": "string"
        },
        {
          "name": "asnNumeric",
          "type": "integer"
        },
        {
          "name": "organisation",
          "type": "string"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "registry",
          "type": "string"
        },
        {
          "name": "registeredCountry",
          "type": "string"
        },
        {
          "name": "registeredCountryName",
          "type": "string"
        },
        {
          "name": "totalIpv4Addresses",
          "type": "integer"
        },
        {
          "name": "rank",
          "type": "integer"
        },
        {
          "name": "rankText",
          "type": "string"
        }
      ]
    },
    {
      "name": "rankText",
      "type": "string"
    },
    {
      "name": "totalTransitTo",
      "type": "integer"
    },
    {
      "name": "transitTo",
      "type": "array",
      "fields": [
        {
          "name": "asn",
          "type": "string"
        },
        {
          "name": "asnNumeric",
          "type": "integer"
        },
        {
          "name": "organisation",
          "type": "string"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "registry",
          "type": "string"
        },
        {
          "name": "registeredCountry",
          "type": "string"
        },
        {
          "name": "registeredCountryName",
          "type": "string"
        },
        {
          "name": "totalIpv4Addresses",
          "type": "integer"
        },
        {
          "name": "rank",
          "type": "integer"
        },
        {
          "name": "rankText",
          "type": "string"
        }
      ]
    },
    {
      "name": "confidenceArea",
      "type": "array",
      "fields": [
        {
          "name": "latitude",
          "type": "number"
        },
        {
          "name": "longitude",
          "type": "number"
        }
      ]
    }
  ],
  "asn-info-receiving-from": [
    {
      "name": "asn",
      "type": "string"
    },
    {
      "name": "asnNumeric",
      "type": "integer"
    },
    {
      "name": "organisation",
      "type": "string"
    },
    {
      "name": "name",
      "type": "string"
    },
    {
      "name": "registry",
      "type": "string"
    },
    {
      "name": "registeredCountry",
      "type": "string"
    },
    {
      "name": "registeredCountryName",
      "type": "string"
    },
    {
      "name": "registrationDate",
      "type": "string"
    },
    {
      "name": "registrationLastChange",
      "type": "string"
    },
    {
      "name": "totalIpv4Addresses",
      "type": "integer"
    },
    {
      "name": "totalIpv4Prefixes",
      "type": "integer"
    },
    {
      "name": "totalIpv4BogonPrefixes",
      "type": "integer"
    },
    {
      "name": "totalIpv6Prefixes",
      "type": "integer"
    },
    {
      "name": "totalIpv6BogonPrefixes",
      "type": "integer"
    },
    {
      "name": "totalReceivingFrom",
      "type": "integer"
    },
    {
      "name": "rank",
      "type": "integer"
    },
    {
      "name": "receivingFrom",
      "type": "array",
      "fields": [
        {
          "name": "asn",
          "type": "string"
        },
        {
          "name": "asnNumeric",
          "type": "integer"
        },
        {
          "name": "organisation",
          "type": "string"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "registry",
          "type": "string"
        },
        {
          "name": "registeredCountry",
          "type": "string"
        },
        {
          "name": "registeredCountryName",
          "type": "string"
        },
        {
          "name": "totalIpv4Addresses",
          "type": "integer"
        },
        {
          "name": "rank",
          "type": "integer"
        },
        {
          "name": "rankText",
          "type": "string"
        }
      ]
    },
    {
      "name": "rankText",
      "type": "string"
    }
  ],
  "asn-info-transit-to": [
    {
      "name": "asn",
      "type": "string"
    },
    {
      "name": "asnNumeric",
      "type": "integer"
    },
    {
      "name": "organisation",
      "type": "string"
    },
    {
      "name": "name",
      "type": "string"
    },
    {
      "name": "registry",
      "type": "string"
    },
    {
      "name": "registeredCountry",
      "type": "string"
    },
    {
      "name": "registeredCountryName",
      "type": "string"
    },
    {
      "name": "registrationDate",
      "type": "string"
    },
    {
      "name": "registrationLastChange",
      "type": "string"
    },
    {
      "name": "totalIpv4Addresses",
      "type": "integer"
    },
    {
      "name": "totalIpv4Prefixes",
      "type": "integer"
    },
    {
      "name": "totalIpv4BogonPrefixes",
      "type": "integer"
    },
    {
      "name": "totalIpv6Prefixes",
      "type": "integer"
    },
    {
      "name": "totalIpv6BogonPrefixes",
      "type": "integer"
    },
    {
      "name": "rank",
      "type": "integer"
    },
    {
      "name": "rankText",
      "type": "string"
    },
    {
      "name": "totalTransitTo",
      "type": "integer"
    },
    {
      "name": "transitTo",
      "type": "array",
      "fields": [
        {
          "name": "asn",
          "type": "string"
        },
        {
          "name": "asnNumeric",
          "type": "integer"
        },
        {
          "name": "organisation",
          "type": "string"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "registry",
          "type": "string"
        },
        {
          "name": "registeredCountry",
          "type": "string"
        },
        {
          "name": "registeredCountryName",
          "type": "string"
        },
        {
          "name": "totalIpv4Addresses",
          "type": "integer"
        },
        {
          "name": "rank",
          "type": "integer"
        },
        {
          "name": "rankText",
          "type": "string"
        }
      ]
    }
  ],
  "asn-rank-list": [
    {
      "name": "total",
      "type": "integer"
    },
    {
      "name": "offset",
      "type": "integer"
    },
    {
      "name": "batch",
      "type": "integer"
    },
    {
      "name": "asns",
      "type": "array",
      "fields": [
        {
          "name": "asn",
          "type": "string"
        },
        {
          "name": "asnNumeric",
          "type": "integer"
        },
        {
          "name": "organisation",
          "type": "string"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "registry",
          "type": "string"
        },
        {
          "name": "registeredCountry",
          "type": "string"
        },
        {
          "name": "registeredCountryName",
          "type": "string"
        },
        {
          "name": "totalIpv4Addresses",
          "type": "integer"
        },
        {
          "name": "rank",
          "type": "integer"
        },
        {
          "name": "rankText",
          "type": "string"
        }
      ]
    }
  ],
  "prefixes-list": [
    {
      "name": "total",
      "type": "integer"
    },
    {
      "name": "offset",
      "type": "integer"
    },
    {
      "name": "batch",
      "type": "integer"
    },
    {
      "name": "prefixes",
      "type": "array",
      "fields": [
        {
          "name": "bgpPrefix",
          "type": "string"
        },
        {
          "name": "bgpPrefixNetworkAddress",
          "type": "string"
        },
        {
          "name": "bgpPrefixLastAddress",
          "type": "string"
        },
        {
          "name": "registryStatus",
          "type": "string"
        },
        {
          "name": "isBogon",
          "type": "boolean"
        },
        {
          "name": "isAnnounced",
          "type": "boolean"
        },
        {
          "name": "carriers",
          "type": "array",
          "fields": [
            {
              "name": "asn",
              "type": "string"
            },
            {
              "name": "asnNumeric",
              "type": "integer"
            },
            {
              "name": "organisation",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "registry",
              "type": "string"
            },
            {
              "name": "registeredCountry",
              "type": "string"
            },
            {
              "name": "registeredCountryName",
              "type": "string"
            },
            {
              "name": "totalIpv4Addresses",
              "type": "integer"
            },
            {
              "name": "rank",
              "type": "integer"
            },
            {
              "name": "rankText",
              "type": "string"
            }
          ]
        }
      ]
    }
  ],
  "address-space-stats-ipv4": [
    {
      "name": "totalAddresses",
      "type": "integer"
    },
    {
      "name": "totalAnnounced",
      "type": "integer"
    },
    {
      "name": "totalBogon",
      "type": "integer"
    },
    {
      "name": "distribution",
      "type": "array",
      "fields": [
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "totalAddresses",
          "type": "integer"
        },
        {
          "name": "totalAnnounced",
          "type": "integer"
        },
        {
          "name": "totalBogon",
          "type": "integer"
        },
        {
          "name": "rirs",
          "type": "array",
          "fields": [
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "totalAddresses",
              "type": "integer"
            },
            {
              "name": "totalAnnounced",
              "type": "integer"
            },
            {
              "name": "totalBogon",
              "type": "integer"
            }
          ]
        }
      ]
    },
    {
      "name": "updated",
      "type": "string"
    },
    {
      "name": "bgpDataTimeStamp",
      "type": "string"
    },
    {
      "name": "registryDataTimeStamp",
      "type": "string"
    }
  ],
  "network-by-cidr": [
    {
      "name": "cidr",
      "type": "string"
    },
    {
      "name": "parent",
      "type": "string"
    },
    {
      "name": "networks",
      "type": "array",
      "fields": [
        {
          "name": "cidr",
          "type": "string"
        },
        {
          "name": "type",
          "type": "string"
        },
        {
          "name": "deepCount",
          "type": "integer"
        },
        {
          "name": "totalAnnounced",
          "type": "integer"
        },
        {
          "name": "size",
          "type": "integer"
        },
        {
          "name": "bogonsCount",
          "type": "integer"
        },
        {
          "name": "subnets",
          "type": "array of IPrefixTreeResult"
        },
        {
          "name": "registry",
          "type": "string"
        },
        {
          "name": "registryStatus",
          "type": "string"
        },
        {
          "name": "registeredCountry",
          "type": "string"
        },
        {
          "name": "registeredCountryName",
          "type": "string"
        },
        {
          "name": "organisation",
          "type": "string"
        },
        {
          "name": "isReachableGlobally",
          "type": "boolean"
        },
        {
          "name": "isBogon",
          "type": "boolean"
        },
        {
          "name": "bgpPrefix",
          "type": "string"
        },
        {
          "name": "bgpPrefixNetworkAddress",
          "type": "string"
        },
        {
          "name": "bgpPrefixLastAddress",
          "type": "string"
        },
        {
          "name": "totalAddresses",
          "type": "integer"
        },
        {
          "name": "carriers",
          "type": "array",
          "fields": [
            {
              "name": "asn",
              "type": "string"
            },
            {
              "name": "asnNumeric",
              "type": "integer"
            },
            {
              "name": "organisation",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "registry",
              "type": "string"
            },
            {
              "name": "registeredCountry",
              "type": "string"
            },
            {
              "name": "registeredCountryName",
              "type": "string"
            },
            {
              "name": "registrationDate",
              "type": "string"
            },
            {
              "name": "registrationLastChange",
              "type": "string"
            },
            {
              "name": "totalIpv4Addresses",
              "type": "integer"
            },
            {
              "name": "totalIpv4Prefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv4BogonPrefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv6Prefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv6BogonPrefixes",
              "type": "integer"
            },
            {
              "name": "rank",
              "type": "integer"
            },
            {
              "name": "rankText",
              "type": "string"
            }
          ]
        },
        {
          "name": "viaCarriers",
          "type": "array",
          "fields": [
            {
              "name": "asn",
              "type": "string"
            },
            {
              "name": "asnNumeric",
              "type": "integer"
            },
            {
              "name": "organisation",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "registry",
              "type": "string"
            },
            {
              "name": "registeredCountry",
              "type": "string"
            },
            {
              "name": "registeredCountryName",
              "type": "string"
            },
            {
              "name": "totalIpv4Addresses",
              "type": "integer"
            },
            {
              "name": "rank",
              "type": "integer"
            },
            {
              "name": "rankText",
              "type": "string"
            }
          ]
        },
        {
          "name": "totalSubnets",
          "type": "integer"
        }
      ]
    },
    {
      "name": "network",
      "type": "object",
      "fields": [
        {
          "name": "registry",
          "type": "string"
        },
        {
          "name": "registryStatus",
          "type": "string"
        },
        {
          "name": "registeredCountry",
          "type": "string"
        },
        {
          "name": "registeredCountryName",
          "type": "string"
        },
        {
          "name": "organisation",
          "type": "string"
        },
        {
          "name": "isReachableGlobally",
          "type": "boolean"
        },
        {
          "name": "isBogon",
          "type": "boolean"
        },
        {
          "name": "bgpPrefix",
          "type": "string"
        },
        {
          "name": "bgpPrefixNetworkAddress",
          "type": "string"
        },
        {
          "name": "bgpPrefixLastAddress",
          "type": "string"
        },
        {
          "name": "totalAddresses",
          "type": "integer"
        },
        {
          "name": "carriers",
          "type": "array",
          "fields": [
            {
              "name": "asn",
              "type": "string"
            },
            {
              "name": "asnNumeric",
              "type": "integer"
            },
            {
              "name": "organisation",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "registry",
              "type": "string"
            },
            {
              "name": "registeredCountry",
              "type": "string"
            },
            {
              "name": "registeredCountryName",
              "type": "string"
            },
            {
              "name": "registrationDate",
              "type": "string"
            },
            {
              "name": "registrationLastChange",
              "type": "string"
            },
            {
              "name": "totalIpv4Addresses",
              "type": "integer"
            },
            {
              "name": "totalIpv4Prefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv4BogonPrefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv6Prefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv6BogonPrefixes",
              "type": "integer"
            },
            {
              "name": "rank",
              "type": "integer"
            },
            {
              "name": "rankText",
              "type": "string"
            }
          ]
        },
        {
          "name": "viaCarriers",
          "type": "array",
          "fields": [
            {
              "name": "asn",
              "type": "string"
            },
            {
              "name": "asnNumeric",
              "type": "integer"
            },
            {
              "name": "organisation",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "registry",
              "type": "string"
            },
            {
              "name": "registeredCountry",
              "type": "string"
            },
            {
              "name": "registeredCountryName",
              "type": "string"
            },
            {
              "name": "totalIpv4Addresses",
              "type": "integer"
            },
            {
              "name": "rank",
              "type": "integer"
            },
            {
              "name": "rankText",
              "type": "string"
            }
          ]
        },
        {
          "name": "totalSubnets",
          "type": "integer"
        },
        {
          "name": "subnets",
          "type": "array",
          "fields": [
            {
              "name": "startAddress",
              "type": "string"
            },
            {
              "name": "endAddress",
              "type": "string"
            },
            {
              "name": "organisation",
              "type": "string"
            },
            {
              "name": "registeredCountry",
              "type": "string"
            },
            {
              "name": "registeredCountryName",
              "type": "string"
            }
          ]
        }
      ]
    }
  ],
  "tor-exit-nodes-list": [
    {
      "name": "total",
      "type": "integer"
    },
    {
      "name": "offset",
      "type": "integer"
    },
    {
      "name": "batch",
      "type": "integer"
    },
    {
      "name": "nodes",
      "type": "array",
      "fields": [
        {
          "name": "ip",
          "type": "string"
        },
        {
          "name": "countryName",
          "type": "string"
        },
        {
          "name": "countryCode",
          "type": "string"
        },
        {
          "name": "carriers",
          "type": "array",
          "fields": [
            {
              "name": "asn",
              "type": "string"
            },
            {
              "name": "asnNumeric",
              "type": "integer"
            },
            {
              "name": "organisation",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "registry",
              "type": "string"
            },
            {
              "name": "registeredCountry",
              "type": "string"
            },
            {
              "name": "registeredCountryName",
              "type": "string"
            },
            {
              "name": "registrationDate",
              "type": "string"
            },
            {
              "name": "registrationLastChange",
              "type": "string"
            },
            {
              "name": "totalIpv4Addresses",
              "type": "integer"
            },
            {
              "name": "totalIpv4Prefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv4BogonPrefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv6Prefixes",
              "type": "integer"
            },
            {
              "name": "totalIpv6BogonPrefixes",
              "type": "integer"
            },
            {
              "name": "rank",
              "type": "integer"
            },
            {
              "name": "rankText",
              "type": "string"
            }
          ]
        }
      ]
    }
  ],
  "email-verify": [
    {
      "name": "inputData",
      "type": "string"
    },
    {
      "name": "isValid",
      "type": "boolean"
    },
    {
      "name": "isSyntaxValid",
      "type": "boolean"
    },
    {
      "name": "isMailServerDefined",
      "type": "boolean"
    },
    {
      "name": "isKnownSpammerDomain",
      "type": "boolean"
    },
    {
      "name": "isDisposable",
      "type": "boolean"
    }
  ],
  "phone-number-validate": [
    {
      "name": "isValid",
      "type": "boolean"
    },
    {
      "name": "e164Format",
      "type": "string"
    },
    {
      "name": "internationalFormat",
      "type": "string"
    },
    {
      "name": "nationalFormat",
      "type": "string"
    },
    {
      "name": "location",
      "type": "string"
    },
    {
      "name": "lineType",
      "type": "string"
    },
    {
      "name": "country",
      "type": "object",
      "fields": [
        {
          "name": "isoAlpha2",
          "type": "string"
        },
        {
          "name": "isoAlpha3",
          "type": "string"
        },
        {
          "name": "m49Code",
          "type": "integer"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "isoName",
          "type": "string"
        },
        {
          "name": "isoNameFull",
          "type": "string"
        },
        {
          "name": "isoAdminLanguages",
          "type": "array",
          "fields": [
            {
              "name": "isoAlpha3",
              "type": "string"
            },
            {
              "name": "isoAlpha2",
              "type": "string"
            },
            {
              "name": "isoName",
              "type": "string"
            },
            {
              "name": "nativeName",
              "type": "string"
            }
          ]
        },
        {
          "name": "unRegion",
          "type": "string"
        },
        {
          "name": "currency",
          "type": "object",
          "fields": [
            {
              "name": "numericCode",
              "type": "integer"
            },
            {
              "name": "code",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "minorUnits",
              "type": "integer"
            }
          ]
        },
        {
          "name": "wbRegion",
          "type": "object",
          "fields": [
            {
              "name": "id",
              "type": "string"
            },
            {
              "name": "iso2Code",
              "type": "string"
            },
            {
              "name": "value",
              "type": "string"
            }
          ]
        },
        {
          "name": "wbIncomeLevel",
          "type": "object",
          "fields": [
            {
              "name": "id",
              "type": "string"
            },
            {
              "name": "iso2Code",
              "type": "string"
            },
            {
              "name": "value",
              "type": "string"
            }
          ]
        },
        {
          "name": "callingCode",
          "type": "string"
        },
        {
          "name": "countryFlagEmoji",
          "type": "string"
        },
        {
          "name": "wikidataId",
          "type": "string"
        },
        {
          "name": "geonameId",
          "type": "integer"
        },
        {
          "name": "isIndependent",
          "type": "boolean"
        }
      ]
    }
  ],
  "phone-number-validate-by-ip": [
    {
      "name": "isValid",
      "type": "boolean"
    },
    {
      "name": "e164Format",
      "type": "string"
    },
    {
      "name": "internationalFormat",
      "type": "string"
    },
    {
      "name": "nationalFormat",
      "type": "string"
    },
    {
      "name": "location",
      "type": "string"
    },
    {
      "name": "lineType",
      "type": "string"
    },
    {
      "name": "country",
      "type": "object",
      "fields": [
        {
          "name": "isoAlpha2",
          "type": "string"
        },
        {
          "name": "isoAlpha3",
          "type": "string"
        },
        {
          "name": "m49Code",
          "type": "integer"
        },
        {
          "name": "name",
          "type": "string"
        },
        {
          "name": "isoName",
          "type": "string"
        },
        {
          "name": "isoNameFull",
          "type": "string"
        },
        {
          "name": "isoAdminLanguages",
          "type": "array",
          "fields": [
            {
              "name": "isoAlpha3",
              "type": "string"
            },
            {
              "name": "isoAlpha2",
              "type": "string"
            },
            {
              "name": "isoName",
              "type": "string"
            },
            {
              "name": "nativeName",
              "type": "string"
            }
          ]
        },
        {
          "name": "unRegion",
          "type": "string"
        },
        {
          "name": "currency",
          "type": "object",
          "fields": [
            {
              "name": "numericCode",
              "type": "integer"
            },
            {
              "name": "code",
              "type": "string"
            },
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "minorUnits",
              "type": "integer"
            }
          ]
        },
        {
          "name": "wbRegion",
          "type": "object",
          "fields": [
            {
              "name": "id",
              "type": "string"
            },
            {
              "name": "iso2Code",
              "type": "string"
            },
            {
              "name": "value",
              "type": "string"
            }
          ]
        },
        {
          "name": "wbIncomeLevel",
          "type": "object",
          "fields": [
            {
              "name": "id",
              "type": "string"
            },
            {
              "name": "iso2Code",
              "type": "string"
            },
            {
              "name": "value",
              "type": "string"
            }
          ]
        },
        {
          "name": "callingCode",
          "type": "string"
        },
        {
          "name": "countryFlagEmoji",
          "type": "string"
        },
        {
          "name": "wikidataId",
          "type": "string"
        },
        {
          "name": "geonameId",
          "type": "integer"
        },
        {
          "name": "isIndependent",
          "type": "boolean"
        }
      ]
    }
  ],
  "reverse-geocode": [
    {
      "name": "latitude",
      "type": "number"
    },
    {
      "name": "longitude",
      "type": "number"
    },
    {
      "name": "localityLanguageRequested",
      "type": "string"
    },
    {
      "name": "continent",
      "type": "string"
    },
    {
      "name": "continentCode",
      "type": "string"
    },
    {
      "name": "countryName",
      "type": "string"
    },
    {
      "name": "countryCode",
      "type": "string"
    },
    {
      "name": "principalSubdivision",
      "type": "string"
    },
    {
      "name": "principalSubdivisionCode",
      "type": "string"
    },
    {
      "name": "city",
      "type": "string"
    },
    {
      "name": "locality",
      "type": "string"
    },
    {
      "name": "postcode",
      "type": "string"
    },
    {
      "name": "plusCode",
      "type": "string"
    },
    {
      "name": "fips",
      "type": "object",
      "fields": [
        {
          "name": "state",
          "type": "string"
        },
        {
          "name": "county",
          "type": "string"
        },
        {
          "name": "countySubdivision",
          "type": "string"
        },
        {
          "name": "place",
          "type": "string"
        }
      ]
    },
    {
      "name": "csdCode",
      "type": "string"
    },
    {
      "name": "localityInfo",
      "type": "object",
      "fields": [
        {
          "name": "administrative",
          "type": "array",
          "fields": [
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "description",
              "type": "string"
            },
            {
              "name": "isoName",
              "type": "string"
            },
            {
              "name": "order",
              "type": "integer"
            },
            {
              "name": "adminLevel",
              "type": "integer"
            },
            {
              "name": "isoCode",
              "type": "string"
            },
            {
              "name": "wikidataId",
              "type": "string"
            },
            {
              "name": "geonameId",
              "type": "integer"
            },
            {
              "name": "chinaAdminCode",
              "type": "string"
            }
          ]
        },
        {
          "name": "informative",
          "type": "array",
          "fields": [
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "description",
              "type": "string"
            },
            {
              "name": "isoName",
              "type": "string"
            },
            {
              "name": "order",
              "type": "integer"
            },
            {
              "name": "adminLevel",
              "type": "integer"
            },
            {
              "name": "isoCode",
              "type": "string"
            },
            {
              "name": "wikidataId",
              "type": "string"
            },
            {
              "name": "geonameId",
              "type": "integer"
            },
            {
              "name": "chinaAdminCode",
              "type": "string"
            }
          ]
        }
      ]
    }
  ],
  "reverse-geocode-with-timezone": [
    {
      "name": "latitude",
      "type": "number"
    },
    {
      "name": "longitude",
      "type": "number"
    },
    {
      "name": "localityLanguageRequested",
      "type": "string"
    },
    {
      "name": "continent",
      "type": "string"
    },
    {
      "name": "continentCode",
      "type": "string"
    },
    {
      "name": "countryName",
      "type": "string"
    },
    {
      "name": "countryCode",
      "type": "string"
    },
    {
      "name": "principalSubdivision",
      "type": "string"
    },
    {
      "name": "principalSubdivisionCode",
      "type": "string"
    },
    {
      "name": "city",
      "type": "string"
    },
    {
      "name": "locality",
      "type": "string"
    },
    {
      "name": "postcode",
      "type": "string"
    },
    {
      "name": "plusCode",
      "type": "string"
    },
    {
      "name": "fips",
      "type": "object",
      "fields": [
        {
          "name": "state",
          "type": "string"
        },
        {
          "name": "county",
          "type": "string"
        },
        {
          "name": "countySubdivision",
          "type": "string"
        },
        {
          "name": "place",
          "type": "string"
        }
      ]
    },
    {
      "name": "csdCode",
      "type": "string"
    },
    {
      "name": "localityInfo",
      "type": "object",
      "fields": [
        {
          "name": "administrative",
          "type": "array",
          "fields": [
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "description",
              "type": "string"
            },
            {
              "name": "isoName",
              "type": "string"
            },
            {
              "name": "order",
              "type": "integer"
            },
            {
              "name": "adminLevel",
              "type": "integer"
            },
            {
              "name": "isoCode",
              "type": "string"
            },
            {
              "name": "wikidataId",
              "type": "string"
            },
            {
              "name": "geonameId",
              "type": "integer"
            },
            {
              "name": "chinaAdminCode",
              "type": "string"
            }
          ]
        },
        {
          "name": "informative",
          "type": "array",
          "fields": [
            {
              "name": "name",
              "type": "string"
            },
            {
              "name": "description",
              "type": "string"
            },
            {
              "name": "isoName",
              "type": "string"
            },
            {
              "name": "order",
              "type": "integer"
            },
            {
              "name": "adminLevel",
              "type": "integer"
            },
            {
              "name": "isoCode",
              "type": "string"
            },
            {
              "name": "wikidataId",
              "type": "string"
            },
            {
              "name": "geonameId",
              "type": "integer"
            },
            {
              "name": "chinaAdminCode",
              "type": "string"
            }
          ]
        }
      ]
    },
    {
      "name": "timeZone",
      "type": "object",
      "fields": [
        {
          "name": "ianaTimeId",
          "type": "string"
        },
        {
          "name": "displayName",
          "type": "string"
        },
        {
          "name": "effectiveTimeZoneFull",
          "type": "string"
        },
        {
          "name": "effectiveTimeZoneShort",
          "type": "string"
        },
        {
          "name": "utcOffsetSeconds",
          "type": "integer"
        },
        {
          "name": "utcOffset",
          "type": "string"
        },
        {
          "name": "isDaylightSavingTime",
          "type": "boolean"
        },
        {
          "name": "localTime",
          "type": "string"
        },
        {
          "name": "utcTime",
          "type": "string"
        }
      ]
    }
  ],
  "timezone-by-location": [
    {
      "name": "ianaTimeId",
      "type": "string"
    },
    {
      "name": "displayName",
      "type": "string"
    },
    {
      "name": "effectiveTimeZoneFull",
      "type": "string"
    },
    {
      "name": "effectiveTimeZoneShort",
      "type": "string"
    },
    {
      "name": "utcOffsetSeconds",
      "type": "integer"
    },
    {
      "name": "utcOffset",
      "type": "string"
    },
    {
      "name": "isDaylightSavingTime",
      "type": "boolean"
    },
    {
      "name": "localTime",
      "type": "string"
    },
    {
      "name": "utcTime",
      "type": "string"
    }
  ]
}

END_CATALOG
      FIELDS = JSON.parse(RAW).freeze

      def self.fields(endpoint_id)
        FIELDS.fetch(endpoint_id) do
          raise KeyError, "unknown endpoint #{endpoint_id}"
        end
      end
    end
  end
end
