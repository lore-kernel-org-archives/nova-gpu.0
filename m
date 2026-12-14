Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797280221;
	b=1lR7azRdafZSi3dRTsZ/6jvXzA91RGnTqICZMCEW37IPTp1TCobYKPaAGdfD7Wa8UNqL
	 QsuT44GzXx38mNgToI6bIosAtnfoeeMu2BLl9IiU/Q60tNC1Sy4EhCTd5m0dnwixbFaS9
	 bt6f0FZXlAD3Ibfe3a8znExqoEcopL/hXMOv1g87YkoSrZKq/A3bUVPKivo8W4DHaIyzp
	 FuskjL78rIrNO7AkX0IIs2qFHiWHLl/cVvAywdgdQIrIl88MRSUNlU2ZHAspeXvo2EYWn
	 kyTEFLr1HVSkbt0sY7d8GRKjbKNzg1VEGC6sNF0X6Rty/+/u1YuiCaYR5EPgm9YCHUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280221;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=UhCbhwARvgjAh841Q5yX6duoXKxaQi1BFYLS7sl6YsE=;
	b=JS/mVTObgqtwd3A8L758CcrY39BumaSlehBW86GaCxiWQwIzvYtBO19wFFBSIB7xV4dy
	 U76G9wLC9SbfXxNMr1n1CbNB6CpRnhqK1xzOKz5zjIN3YxCyaYx5W8LdaJkuUlndPVOEC
	 pg1Y7CZVV69WetAOyRaWLaUWaJMpfg/Sm7K3rdbZmGMuVil6m0vIrz/GtsftPwkOQ3inr
	 KtSBi6ECTjypBZPjw2k4N9w6HVv6EqzMVAdrFjeeWQPCr4NbDVtneaTygtkJO+isgnolV
	 eAbiR6Rd+tI517X06YXwPdAfxju+ZMHLy4wxsBWNqhRC2ZWYhZHGO69bNsOZCOgkXow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HLlkZD0b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.21
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011021.outbound.protection.outlook.com [52.101.52.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4951606A327
	for <nova-gpu@lists.linux.dev>; Mon, 14 Dec 2026 20:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4951606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HLlkZD0b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XgB4FZSWZUvT2TMQaBo/ClPdTxPnf7prSFKtQyysnrsZmlWU8+BW2W/JgDFi/HRhaOIyDb/qJfEnWYWcv6BtJyIZTxiqqp8q57pGqMaSRnV5JCNG+KspZTxucoM3Y0xkBxMgqzn+UQNvDeiRkn2ySNws7KNlUE4R3h2EUI2O5Z2h/tuiURCM083advIJo7mNIYGHFIcpAJ9yMDtfcul3wCaafbBQKNjN8fB6Z3gHD/xVsGj1aqC1M6BwGdbqe063vxBdWX3P+DgEoYwNpJQ+argn2eJGFr1kBiwMDvQm7rwUdYpkfgzR51rgqpo0/DFCJbfOOXOW+RYm3F7LJ48iWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UhCbhwARvgjAh841Q5yX6duoXKxaQi1BFYLS7sl6YsE=;
 b=dMDgMtLNhQXodUZaQbcH6lWan/vbD4bJuxKdN6ypixKo6RHLAiooNFczDoVYnkKBWPuhFqmjznQEkguw2OUPO4JCleLROjSGYAwxHtf0WolUwMZuV7a68iQFlTkajIgBdxg9ENhpYvT07bxcvvSmCyyJoaP4Pm0yys03EquuIZ9ldg7kMW4vFtfv+q4Jzm/FYLoMWdthxekHNDXsFL29SGRw8WzI2l9Pfm3K9onErKPWgvqSZPJnLadGw6zORvqDvPZzDY48OuLDVbEwaVziOd5Td4L/Z5OyXdVQb7kPUoiQF6scl7aFtX2m1Ufpp5dS4OGvfNUqjiyyd3TSiRhnag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UhCbhwARvgjAh841Q5yX6duoXKxaQi1BFYLS7sl6YsE=;
 b=HLlkZD0b/NN+T5JmsXK2YoysDF2oO+rEPq3MUfiJ4JMw32ubaGcbHuYnPwEG3CZEomlA2XMvMd0tgU3qL1nz6GpKmytUOI1Nzs53TsduUt3bHscN4GN1EyYkmCrhsk0wqTP6JtupXuKtKJc0DVymPiJ75Zw59xt0rBImrSB5eeBnzegzg+M3bj2g4fgI70h9EXSchZEv0QscSLHM+VExuPRyWxhJFudSXCLUShHf7UngL3mQY1FHMgoRB6+vcOangiMFnpkVWebTHmRvSsGNKyC+8LHxh60cF3svS/c2+A3OknPAiayzFmWjf+g+K9fGLqIaF9FefEX/0LprXPb1kA==
Received: from DM4PR12MB8560.namprd12.prod.outlook.com (2603:10b6:8:189::20)
 by IA6PR12MB841838.namprd12.prod.outlook.com (2603:10b6:208:600::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 14 Dec
 2026 20:30:10 +0000
Received: from DM4PR12MB8560.namprd12.prod.outlook.com
 ([fe80::2a0:5969:cbaf:e311]) by DM4PR12MB8560.namprd12.prod.outlook.com
 ([fe80::2a0:5969:cbaf:e311%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 20:30:10 +0000
From: Timur Tabi <ttabi@nvidia.com>
To: Zhi Wang <zhiw@nvidia.com>, "dakr@kernel.org" <dakr@kernel.org>, Alexandre
 Courbot <acourbot@nvidia.com>
CC: "lossin@kernel.org" <lossin@kernel.org>, "a.hindborg@kernel.org"
	<a.hindborg@kernel.org>, "boqun.feng@gmail.com" <boqun.feng@gmail.com>,
	"ojeda@kernel.org" <ojeda@kernel.org>, "simona@ffwll.ch" <simona@ffwll.ch>,
	"tmgross@umich.edu" <tmgross@umich.edu>, "alex.gaynor@gmail.com"
	<alex.gaynor@gmail.com>, "nova-gpu@lists.linux.dev"
	<nova-gpu@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, John Hubbard <jhubbard@nvidia.com>,
	"bjorn3_gh@protonmail.com" <bjorn3_gh@protonmail.com>, "zhiwang@kernel.org"
	<zhiwang@kernel.org>, Eliot Courtney <ecourtney@nvidia.com>,
	"airlied@gmail.com" <airlied@gmail.com>, "aliceryhl@google.com"
	<aliceryhl@google.com>, "gary@garyguo.net" <gary@garyguo.net>, Alistair
 Popple <apopple@nvidia.com>
Subject: Re: [PATCH] gpu: nova-core: gsp: add missing parameters to GSP_INIT
Thread-Topic: [PATCH] gpu: nova-core: gsp: add missing parameters to GSP_INIT
Thread-Index: AQHdjAJdFjl6XLLl0UegL3fxwegplrdc+8MA
Date: Mon, 14 Dec 2026 20:30:10 +0000
Message-ID: <58929841b66721922d947365000e2cc2bf007586.camel@nvidia.com>
References: <20261214192853.2694035-1-zhiw@nvidia.com>
In-Reply-To: <20261214192853.2694035-1-zhiw@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.56.2-9 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB8560:EE_|IA6PR12MB841838:EE_
x-ms-office365-filtering-correlation-id: d7b46ad3-f2f2-4c3c-9f35-08df5a210cad
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|1800799024|376014|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261009223027099003|11063799006;
x-microsoft-antispam-message-info:
 r2FW4EyJ0miSIlsiWuFhUuRJKTplD3lFq1F+zp2MmFHqiqFYurAUBkd2LSf12cEei1phqbtkWpIkqGjz3O+eGngE6ROjKifAqTzsrRMka5TRBkEa1YTENtQOpvRx494lQeg7+uJsF+qEqgDM0nINAknjfyEelXsRSV0Vx/J0Gn3W92KilZqxFny472wrpFkZKtBHW0HQbjy3bfOBQZ/XvozX9RA0t1gX2oHDtO4N0RkqVsZumcnRuXtiDCQSWvLSTM3V7smp4BLWSQXh4LWji24kIYt1XXKhLk1PhDxJTGAAx3wTSZgi7KjFAym4WiIGRRZcb+YrwD+1wDNg9reMJALNK40nUnSxWLo3LCa2FDwgHwIl59V9YL36LpyHhIcpq9SmP/ZPconSwc3lM2aNu4kG1nyGdOlYqpnshIwZrvj14ibB7vaJw/1spbCnRYXAa1RYnLXRW8SNwhky43dZiSQ2mpdTwwmxl2XaXdNWeHfXsG8Tjxe2qSn2LIhoFRG8WaB22txujrhOh/VZGvoz/0SoyjnaliYxLWtIW+VwCTnI9AQ+trg7Da6wNPB/YQPQthwZDobiuRAdVYYb0ioWE1p0wYfwddADP3sHIp6CjJTbSq9YTGsFFxHtJ+WpAO+KzsQlBESR4FHUBFI8XKf3hLa6KCw5EhqdCqQmwqNV1AuKDt2dMiJDgWBgR3oBqcKS0a9w1oX/gvF7aU3omKqCaBRSy3Uw0tos6tc95Vp61V0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB8560.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VFp6aTJhTlhhZUorLzUwQUNSRmV3VzFVSUFnQWdzdThZU01jOWlaVWdmY05W?=
 =?utf-8?B?cEFoY3plQTV0N1NZeXRqamkzQlJ0clhrQlMwL1g3MmxOYkZraXVJWVVRS014?=
 =?utf-8?B?bUR1NVI0UVVhRFcrQkFvdGtaRDNyZktoOWZxNk1HUXk1bjBDUkNiY21YZ2R4?=
 =?utf-8?B?T01zdWNhWnJ3Qi8xaGJoMUtBKzZNSzZmbURZWFRPejVQY0krdm91bVZncU1i?=
 =?utf-8?B?TUMxVVRubXRRanNHbytPdWJSV3g5QWQ0MzYxL0VXa09hd0p4UjZxWG00MnpY?=
 =?utf-8?B?RTVSenFLZU80NlU3NmdIZUVvdStIbXI0bk5TbVNHWU1jZG9iU21Ecks3MUlG?=
 =?utf-8?B?aXdnWVF6a0liR0FiU295SXVqamZFd242aWc4ZFRsZDUvcysxNWlXVEc3R1hw?=
 =?utf-8?B?YlByK3c5U1E1QkF3dmJKR0RmTEkwb0svbE0waUFZeGN6cGp5ZVZhUzlBR0VO?=
 =?utf-8?B?UFBSbVl4V0sra0hYOXJaNFNwT2orTExHQnFWN0RzS3RlVjc3RnpJZExwT3Jq?=
 =?utf-8?B?a1hHckpHNzBoR2F6NG04am4rb3ZwdFFHT05FQ0lBVmNCTzBvRVRPN3Z3eCtU?=
 =?utf-8?B?YW1IMjRENWNWbXp2SnBhYUduOVpVL21PMjRJdGZqVlRlNmhXN1JDU1FjdDlp?=
 =?utf-8?B?c0thbm1zVjVBaVYyaUpVK1IxUE1yRnlWUkJUNnArTEwweFdOMU5QcXUyS3l2?=
 =?utf-8?B?akdIb3U1YjRJczVrWDF6ZE5abGJKZ0N1ZGErOEE4KzJjT1JWdzZLYy93Y0hu?=
 =?utf-8?B?c0ZFL3MxdnEwU3ZyU1crdlN6ckNDZTYxUFZSZW1HUmRNRFN6Vmg1RCtmTkc2?=
 =?utf-8?B?TVpjaGZ2Ukt0SHlTUERJTGhXbThUM2JNOFFDdFA4UkhlT2V4QVN2b2YxTEFs?=
 =?utf-8?B?QVY2MGllSmtUVmJDQTdvVXlsK0VFRXlGMGJlVFBzRlJpdmxhQ3BJYjAzWmM1?=
 =?utf-8?B?aS9nTThwR0I0RWRpSGxLRjhJbDBRRFZTVkZkUVJ3MVpGUCt1cHB5Tm5EUU9k?=
 =?utf-8?B?eENlbFhNcXY3VC96bkFJRldYWnBVM2JiRm04Wm1jVjdBL29UaHFsTG01TWpK?=
 =?utf-8?B?M0xEVnEyMmFaMHJtWnJXNGxKaEh4cVFwVzlyOHZrM2R3UklTU3RtMHo3N3hC?=
 =?utf-8?B?L3N5MTVRVU9reXpyaThrRnB1cE5CL1BEb2hETmNqT01WREtmandJbC9SUTJq?=
 =?utf-8?B?SGdHMzFobWNpd2hrdFJoRUZTZkk1RDB3V0FNOFhKMkdISTZSY1J5WUhmN21p?=
 =?utf-8?B?akQrMW94cmZyTUROaDN3OU9UaklEVkJUeEtNcW5ESVcrTTRjcXFxRSsrSzBF?=
 =?utf-8?B?WUlaeHZWWmxRSUxlMnNmL0dYVWk4OUJtdnA2K1FkcmF1OHhWZHF5Ti9HbXlx?=
 =?utf-8?B?TDg5WWRCQnIvU1BraVIvamtZL0JHdkxQV0pUQnV2MzdkSXdDWWhaYzZURW5H?=
 =?utf-8?B?ZzlVck9xMHFwU1RneTMyeXlkRmtwWlZBcjhiRFdRRTJCUk1KSVJPSzdIa016?=
 =?utf-8?B?MzRCN1plcUp2bWczSWxRTjhiN3hoZTBrK3IxYmJkajd5ajcxQ0JRcXI5SFZp?=
 =?utf-8?B?a0FKV2Q1OEsyK3E3ZG1OQlpjU1puOEtLV2NBeG1qeTZRNUk0QmxvbTRjdUQx?=
 =?utf-8?B?QWh2QW9kTENvNWFEb2hoTm95ellDTDJvVjFsMW81ZEFvbHoyV1RYNFM0aU1n?=
 =?utf-8?B?K1ZvZjh5QVVzdW0wbHIyTjA0NTUrU2E4WWJ4OGYvei9GaFR2TzU0TlJMeVla?=
 =?utf-8?B?SzVYMnhzK0pTMkpqQ0tZdjJmblhtQ1NleFVTZ3V1cEJOWHZMRDY5Ny9Ba2ZN?=
 =?utf-8?B?aVlOWU9EYzV3VGgyeitqQVY1RDBzMmJLRnRPaDdvMnlxRmt4L3lDUTBwR24w?=
 =?utf-8?B?dDZYNEtiK0wyTjNRVWJOd1dGaEFnUnNvcFJGSWFMS0d5b3ladEYxMGRuMFFx?=
 =?utf-8?B?YkIwRFZZNkJDT3dPam1wRUxweDlqdjVUZXlxYTRIK1BweXo1alprSWtLTi91?=
 =?utf-8?B?MEpHelVhNStON2xBeHdCOUtoWDdjTzJPSnpTOS9WK3ZxcTlpR2Z0NHlVTjEx?=
 =?utf-8?B?ZDd2dXF1UFJzdzdWZm9jWTdHbWk1bHBLY2Y0MnFRTVBKU3c0Z2ZkMnhlSE1o?=
 =?utf-8?B?TUxMeGFBbVFteUVodjhHVCtlVnQzdDBHMEJScFkxNFdMU016aXFXQ1FDdU8v?=
 =?utf-8?B?dTcyR0xySWpKK01LMGhmNlpMT3VVNlJvbzREUTVIRXBGRGhKeUh5dm1iY1Zu?=
 =?utf-8?B?Z0o5MU5DOEMvV2ptQ3I4NU5VQlZ4MUhEWXI3Wi9QV3UvNnQ4Q08vZlBpR3ZI?=
 =?utf-8?B?elNXWjlzSXdDamR0YUc3ekhzQWdTdFlrU1BFUkFpOXorVUtYYXFsUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <46E77590B2682148977DE430E61750BB@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB8560.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7b46ad3-f2f2-4c3c-9f35-08df5a210cad
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:30:10.1817
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Wk29LlT1Ke69wdK08BR1d4PybenFelcECWpx/56Y/VQpPOsQqu613cCPewOL90/qq2VvHa+Qx12niOz3bcEk5Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR12MB841838

T24gTW9uLCAyMDI2LTEyLTE0IGF0IDIxOjI4ICswMjAwLCBaaGkgV2FuZyB3cm90ZToNCj4gK8Kg
wqDCoMKgwqDCoMKgIGdwdV9waHlzX2FkZHI6IEtleTx1NjQsIDB4MTAxMD4sDQo+ICvCoMKgwqDC
oMKgwqDCoCBncHVfcGh5c19mYl9hZGRyOiBLZXk8dTY0LCAweDEwMTE+LA0KPiArwqDCoMKgwqDC
oMKgwqAgZ3B1X3BoeXNfaW5zdF9hZGRyOiBLZXk8dTY0LCAweDEwMTI+LA0KPiArwqDCoMKgwqDC
oMKgwqAgZ3B1X3BoeXNfaW9fYWRkcjogS2V5PHU2NCwgMHgxMDEzPiwNCj4gwqDCoMKgwqDCoMKg
wqDCoCBidXNfZGV2aWNlX2Z1bmM6IEtleTx1NjQsIDB4MTAyMD4sDQo+ICvCoMKgwqDCoMKgwqDC
oCBtYXhfdXNlcl92YTogS2V5PHU2NCwgMHgxMDMyPiwNCg0KQXJlIHRoZXNlIG5lZWRlZCBmb3Ig
cjYxNT8gIEkndmUgYmVlbiBhYmxlIHRvIGJvb3QgcjYxNSBhbmQgcjYyMCB3aXRob3V0IHRoZW0u
DQoNCkFsc28sIHRoaXMgcGF0Y2ggY29uZmxpY3RzIHdpdGggQWxvaydzIHRoYXQgYWRkcyB0aGVz
ZSB0aGF0IGFyZSBuZWVkZWQgZm9yIHI2MjA6DQoNCisgICAgICAgIGRlZmF1bHRfdGltZW91dF91
c192Z3B1OiBLZXk8dTMyLCAweDAwYTA+LA0KKyAgICAgICAgZGVmYXVsdF90aW1lb3V0X3VzX2dy
YXBoaWNzX21vZGU6IEtleTx1MzIsIDB4MDBhMT4sDQorICAgICAgICBkZWZhdWx0X3RpbWVvdXRf
dXNfY29tcHV0ZV9tb2RlOiBLZXk8dTMyLCAweDAwYTI+LA0K
