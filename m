Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888632;
	b=wwP/FWJsDi2k52S0zo1+f/bu85dSCmKVSrQ5+vY2H7c5X5hU8Utw0RY051Oa2phSQUoc
	 XkhighY/ud95VZoosDEUUO7XsUhX9v3xXY3468w1NbU4F5ZLpxNQuO7FYgSLNZU3aoueq
	 BbTwAsdFKKohoA6hHYB+WT//IbznWF/Q3w3r1tx/zTAW4yKcXpE7i67C6M6PV4JNMCWZ1
	 r8Fhz7giE6nzNkvINx4zQjlHdCLHmaAjw1/wDqRD31QSb9fA+TCAxTRxipixrxM1Goo8c
	 w9IaVgk0vGhY/LG5ytjtku1InlNN84kxr4ZAGHhnP2jWMakXzPTZaEXNlnB2SLIxsog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888632;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7sWGIw0ZjeMZJJkryDNe210K4uitiwJjkjWLngcz2e0=;
	b=yDpLdFc4Q+1Ix9tDQgPhgADbeACvPgTCnJCP0QVoGAD20XG6TpEZaeivfUI78NLV61aB
	 3gGoJ7GE+p9gOfeI1DGs6dl25Dj5CaziOgxnNZn0/eRDSZ81C3QSb0bN+TlqutgHNKrY2
	 TpkyUnxh38R3myRoNYGuiIhVUsvFCDc85ZAX6uE8twJqRNO+tDwUiYrgpqxxQINwvWoGf
	 uHfwu+YzG/FttGc5xIuIMknh5fk1HJrQKR3MKJHTimMS/D0vnu6B7aQUHM1SdUszPU/Qf
	 jiQ/JdvpjvlcS3qeSkcjjHRclvJ3qFrkGk1h7caNO58+Ahy73Cu6robMug4xRjHjJiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=unzJrVWU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.13
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011013.outbound.protection.outlook.com [52.101.52.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565C6606A337
	for <nova-gpu@lists.linux.dev>; Sat, 28 Nov 2026 17:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 565C6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=unzJrVWU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rmsTYwJmGujqAmYrRGaeTSF1K4kBY0U8PJkbRkAikwl44LZgapJnlPhcz0PL6Qp/iOjKWsMOZaSNq4YC0d5brRwigtzPfgCVPnxXIWVgkQXbQQsu9EZwDRnDswbDV5KJSHP3MvF8l8Zaa6usrbokXhXA8SzoIcZvr0VBvGAsWk6Lww8h/E/AiJZB33KHghgAf5+Ue6IlHfsWy+CACZfYTEfvWGLOYNEqL4nOtq1kGB+FdKWuyAgUjQVOZKEcrdJFS3UG+LqzwZd9BuVBvzjgfznw2ei20tBcV55y0D3yadODHSEd8EwJIktXzLA81RXXRhBoE0TG/v8XVU0qKAdm8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7sWGIw0ZjeMZJJkryDNe210K4uitiwJjkjWLngcz2e0=;
 b=N03N8dRk3WmLuw5PZpDvlPAIBIOpFq96LIR8XBYyXjqNpC3EQ5ro+oXwMEwnrZWqZ6Jnak3XzqIatVNUQNwmxuQpsQP69DgesClq6r5BR0Ook31AAF8qqjTLV+v02l6f0WlDcj4Bq1McpzwgP7r69ewtVz7LsrOKEFDdW2CqfgzgsIR0STnOX1P4U9Cid6lX9F0XNVenJYE3tnp4pLkaQn8wbJzLRdE/vj/9eQSKOrHCjZ0bUuJgkjs1ic82iMfrbGwY4XuezdGxcIW97Nggf+9xV7SlkFQ975A/WujXrtwt/0kK3pfm5Fm5nS3qqJclw06pxSEcFiaK7A6ArB1cng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7sWGIw0ZjeMZJJkryDNe210K4uitiwJjkjWLngcz2e0=;
 b=unzJrVWUG1KTDdeFZqH/av5cGo40bEMvWb0/PVrK9oL0+JJ4UFnzyXrvzghOovAded6XngFGtTjmyEUXE8SdW9BsD2EfGpMuXW//7NfnrBNV6dfRO2Dz1YIFTqXQJH23lGAjvpV8Rk/oEnOyUvBaetgOEkY9exOTViwqHBH83IGlFl22C8g1CFlpSpUF+VrcxfYOdzSRY8LF0carub6uTqrxgjhEAPdcAORbkR6J0FCR/JNNQXHrns0rwpwFtwXagXo/rUC/4TssVNFbqRkQ7rnV8g0G7qB3s1l0bt4RRl/fgMaQjrWCWOtQF++GxDYJKir/JwR2+MHkSUEmVGfFvA==
Received: from MN6PR12MB8568.namprd12.prod.outlook.com (2603:10b6:208:471::19)
 by SJ1PR12MB6049.namprd12.prod.outlook.com (2603:10b6:a03:48c::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 17:57:05 +0000
Received: from MN6PR12MB8568.namprd12.prod.outlook.com
 ([fe80::f13:fa29:e7b3:4d3a]) by MN6PR12MB8568.namprd12.prod.outlook.com
 ([fe80::f13:fa29:e7b3:4d3a%4]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 17:57:05 +0000
From: Timur Tabi <ttabi@nvidia.com>
To: "nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>, Alexandre Courbot
	<acourbot@nvidia.com>, "dakr@kernel.org" <dakr@kernel.org>, Eliot Courtney
	<ecourtney@nvidia.com>, John Hubbard <jhubbard@nvidia.com>
Subject: Re: [PATCH v4 5/7] gpu: nova-core: add TLV versions of WPR heap size
 functions
Thread-Topic: [PATCH v4 5/7] gpu: nova-core: add TLV versions of WPR heap size
 functions
Thread-Index: AQHdfSN5WrCPohoqUkqS04Uwzpc48rdBmfWAgAIvhAA=
Date: Sat, 28 Nov 2026 17:57:05 +0000
Message-ID: <fa58467ac27103eb84ffce60ab0f8646628117fd.camel@nvidia.com>
References: <20261125212445.620391-1-ttabi@nvidia.com>
	 <20261125212445.620391-6-ttabi@nvidia.com>
	 <DN5USM0T3OJW.KRRW20AMA93M@nvidia.com>
In-Reply-To: <DN5USM0T3OJW.KRRW20AMA93M@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.56.2-9 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR12MB8568:EE_|SJ1PR12MB6049:EE_
x-ms-office365-filtering-correlation-id: d2bc5848-cdf3-41de-3d77-08df4d7903a6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|376014|1800799024|23010399003|366016|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261026140227099003|261028144727099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 8xgGBT++u3Nmc4hpeFcHbeU65oiyKgwQ79bzBSWX/YPyYzASaRB0VwoPKz+pccapIqNCsQhwqo74XR0JGrqK8ES/NrwDimK8nmseI2Iue3kmmYOkvDZVzJaTaMsFCmAhV/jssyfiI+9sdr6rTVTs2H7mK+2poVsSX1nc1uPFwB4L5/u4Hq01mgTIlHtdtoHhBB/6EhySn2ncD5AuhQD7dLI1RJTb86ZpU2f7gE/jRG0kzp27P0pH1f5Q1ElKBgOupMelB6EeVjHEZI7bvf+icNYsbLqes7vFi/GiSPhRVVLhy8JCBYnha/3LU+wM3s9gREyVvuRQSBGjqDqs73N6Gv98ddMWWzq1U2y0XRTHRIbiliSnxzse/v5TxC/PBngkIzPVYwAk6D/Ci1TeVeiLm71OyPJ3j6jivq0FLx7mEmKIorVDS9uF9VlwS1wNjGd7iIgNmEC3UZ7B7N3bA8ILIqaF+RXVnaOgcBFUYlx7DEaIev2+FtrjjNUVe2tG6vK4HZWjLwvEyjaVfH5S0vhxfCzsx7rYm/40ilZfrtJk4n/zBU1/76da1bEqBKO10kLSVo9ilXqmYJc/3u6pqcxObnI2i6QWkYovcwYH87ntloPCGMmZJ6e/uoFT228NqzdbmGBLDhbmvnOkv8OcaX8gyWqT9JJrpiGTm3nAGhsdIsAehAxzx1WfJVayEvyDxoY7hH5QOZFPtWV6Ku5M9h8A+Ims+tT/OUt8AkYFSd6b+as=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN6PR12MB8568.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VzVFR0NJekdaT0pwOVpXVnhkQkdrSDR4MGRPRWxoODE0UzlQaE82bVNLNXF2?=
 =?utf-8?B?ME1sdWlCSlY1cHNoYmlON3J2cXVLdmcyaThEY1g0eFplK01yMU5Tem5yWDdO?=
 =?utf-8?B?blJlRFZiRE9qYzR5VTZwV1N4emFtbDBHOHBIUE1ma2dBeDVYQVBnNTMxNFkw?=
 =?utf-8?B?YWkxLy9XVC83WlpkTkpvTXRMV1pDeCt6b0hoM0xhOTFEQjNxSmxINWhUMm9F?=
 =?utf-8?B?ejhlRVZhUjZtNldPWUNOS1lxREVEOHZyMWgrbVFzZTBtR1BNSU5UOHBtWUMy?=
 =?utf-8?B?YkFXSEFCeWpCZGt2WTBmN3h5TDJJY3NBdEhCNFlMTUlXMjBvTHhObTl1SElJ?=
 =?utf-8?B?L2d2QTlxbmc2MWpKOE92cXI0d2lvUCszbllpVXY5cnc4S3liL0JPc1VxckNH?=
 =?utf-8?B?alhzQ1BNcy9Ed0U3Q0g1VzJ0N0p0WnNLUmNNYXBFRmxnWWhCVnFobHZYWnJw?=
 =?utf-8?B?K3RLQStrbVRENGlrRDdDMFJRUzM0Y2xsWmtzbWxVRDV2bEZucXlDd2s1WFV6?=
 =?utf-8?B?RWtJd2s5Qy9ld1M4ckEvQmpZWUx2OG5YV2FnVGFuMDY1V2JxMmZtN3lIdm96?=
 =?utf-8?B?dW5iWTFZNThIS2JaUldNdDFpek5VWmFpN3g2ZWl2V0lCaTlLS09YQWo5UG9T?=
 =?utf-8?B?blRVQUZwR2FzL3FLMldzWHdPTlJhZDQ1ZjlVS0M4Y2hpVUE4MDJVT2R5L3ZD?=
 =?utf-8?B?NkJpRFFtVWVlYVpaaHpubzdoaWlEQTlUUVdON1BIeGpTWG5PRmw3K2dhR2dv?=
 =?utf-8?B?REZyNi8xTjQrSVYxTTluMHZMdnBlYXQ2T0pGM1FwaG1jR2VIUG5VNElXTThG?=
 =?utf-8?B?MkhCTHFuQUJKM2Y1VHdlRjlDZFRXQzB2VjdDT3FoSS84bkhsM1dxaDkwNG1I?=
 =?utf-8?B?NTA5MDlRUlJTaWg2T3dZK0RvZ2l2MG5YZXorNEc3OEJkOUc0SjlZU1hNVUNB?=
 =?utf-8?B?VERHWkZUekcrOVVvSTY4M0ExOHl6a0x6d2NDeTBKVm1aeGI1WGNleE9RTGR4?=
 =?utf-8?B?QWt2ZEJ1V25RdGN1OTFwdU9vL1YxaUFMRmtRdzQyTlBFZnlCUVIxQ3I1REVG?=
 =?utf-8?B?TzdORTh1NGhMUzRaRXJrYTV5UXVGRmpQc3cvUXpPSU1nQnQzQnVpaW15aXZZ?=
 =?utf-8?B?dmFoakQ4cFZWRVVmbWUxREkwTk04UTJmYlBEYTBNZi9IK25pWitkS1pRajdm?=
 =?utf-8?B?YWkzYWRsY0YrdDRtS0tPNnlaMEFKeG45UzdiL3dhSzlLS0Rsc0pXaytwY1BG?=
 =?utf-8?B?ZlMyUmt2aFFCRlA2REZRWFNUbC94Sy9oM2J3QXRxZkk3ekZGMGFqQVF0MXlD?=
 =?utf-8?B?SjlkQUx1UmpkbFJwUnJMcitKbDR0b3hUTTVxdGdvKzBkZEY5aEV1MElnSE5k?=
 =?utf-8?B?Y250ZWI0UnM2R3lSZnpEaWwzUnZ1WHczaEJTeG9odDJnMVRGWkhZM0U3b1Y3?=
 =?utf-8?B?aUs5ZzNQbUlpVUh1R2ZPNjRPak94cE5zYWUxT0s2UU1HRFNDaEFRUFJTQkhM?=
 =?utf-8?B?SW5HdjF1TUQ4V1lNci84UTZVVlZFRFM4T08zbXRSdThaSktFSlFsQjRaUEVw?=
 =?utf-8?B?eGxtNytHcTMyUjk3enNqdzUvbFNVdWNIOTQxY00rK1U1cnNTSUM1WVVkM2Ro?=
 =?utf-8?B?SjIyWlRxMmpja3NuaFRlMksxWXh3WXZVdjh2NjlSdHMweVFFQTUrUzRKeEZu?=
 =?utf-8?B?UlNVa2lDSS9sbkR5NmZ5SVpTYkMzd21nRmxjSXBiaXdiUGhhUjREUWl6SEE4?=
 =?utf-8?B?VnZaSzFCS0ROY1ZueXFHc0N6WUNEOHdENHdIMjg5ZTlLMCtlS01Ja0hUMVla?=
 =?utf-8?B?Vll4WmNrUkpIL3Z6aUw1NjFMcHU3V3d4dmlmTmZBNmZudzRjUVFoSE5LMGk2?=
 =?utf-8?B?cU1rOXowQjEza3FWMFVIOEVtb1creUhBYVkwQ0x2OUhlVHVWUVVrUi9Mcnkz?=
 =?utf-8?B?ZmpqUC8zRmpLcE5rR1RnZEl1MTdEQVU5dEs2VHpqTVVkRjFpVnJvZUFiK1Fs?=
 =?utf-8?B?elRyOGtLQUJBY1BCSVRqdjJ3T3hXNFM4anNJSWl2RjBHalZ0N2VMSGhZMGNR?=
 =?utf-8?B?TkhoUXpLTnJsQTg4L21PTGpFQ0t4MWtGY3ZERkw4QmMvNnZKSEFQdzIrL1Jq?=
 =?utf-8?B?TUdSQlVJUUdDUUsrZ3pkWXVCb3VNZGFWZXJXek8xNEdNbmNobERTSGxYcHFl?=
 =?utf-8?B?WmY2alNUdVlIaE9jVTJPaVVWMkhCVGJkNFRvQ21JMlcreUtGb3ZONTZnODF4?=
 =?utf-8?B?clZBVjVCQUdnVEVoaUdnMzVQdU5xNjQ0bnhyL3M5M0plb0I4Rk9DTE1rZXJ1?=
 =?utf-8?B?TDc4TGUwc01rSE05dDh2a2tSTGZkVUtkamVlRllhQmxjeDRsdGpheGptVEZH?=
 =?utf-8?Q?pMPebUyx4NzxamANDWenrxUEuPCbOutBgbvYmUGNqFOjv?=
x-ms-exchange-antispam-messagedata-1: Ormv+De+yos7mQ==
Content-Type: text/plain; charset="utf-8"
Content-ID: <678AC6C88295104DA4312E09CA852C73@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR12MB8568.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d2bc5848-cdf3-41de-3d77-08df4d7903a6
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Nov 2026 17:57:05.7433
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Pm4gVE4p0LaX4FXJ13ed7JSeOd4eWt3UFKRFruL9EcVXib1MA1qnGnrpiPxI3q2CeJaGricEs/cijnt/yrs5xQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6049

T24gRnJpLCAyMDI2LTExLTI3IGF0IDE3OjM0ICswOTAwLCBFbGlvdCBDb3VydG5leSB3cm90ZToN
Cj4gPiArwqDCoMKgIC8vLyBSZXR1cm5zIHRoZSBXUFIgaGVhcCBzaXplIHRvIHJlc2VydmUgd2hl
biB2R1BVIGlzIGVuYWJsZWQuDQo+ID4gK8KgwqDCoCAjW2V4cGVjdCh1bnVzZWQpXQ0KPiA+ICvC
oMKgwqAgcHViKGNyYXRlKSBmbiB2Z3B1X3dwcl9oZWFwX3NpemUoJnNlbGYsIHRvdGFsX3Zmczog
dTE2KSAtPiBSZXN1bHQ8dTY0PiB7DQo+ID4gK8KgwqDCoMKgwqDCoMKgIC8vdTY0Ojpmcm9tKGJp
bmRpbmdzOjpHU1BfRldfSEVBUF9TSVpFX1ZHUFVfREVGQVVMVCkNCj4gDQo+IFN0aWxsIGhhcyB0
aGUgY29tbWVudGVkIG91dCBsaW5lIHBsdXMgc2F0dXJhdGluZ18qIHNvIEkgdGhpbmsgeW91IG1p
c3NlZA0KPiB1cGRhdGluZyB0aGlzIHBhdGNoLg0KDQpXZWlyZCwgSSBkaWQgbWFrZSB0aG9zZSBj
aGFuZ2VzLiAgSSBldmVuIGRpZCBhIHNlYXJjaCBmb3IgInNhdHVyYXRpbmdfIiB0byBzZWUgaWYg
dGhlcmUgd2VyZSBhbnkNCm90aGVycyB0aGF0IEkgbWlzc2VkLiAgQnV0IHlvdSdyZSByaWdodCwg
dGhleSdyZSBzdGlsbCB0aGVyZSBpbiBteSBjb2RlLg0KDQpJdCBtdXN0IGhhdmUgYmVlbiBhIHJv
Z3VlIEFJLg0K
