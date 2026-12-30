Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798602544;
	b=uIg7cx/Iq+TH/dMZ6HPm23fwrKcrXsTyEGwSHrx004/L3IYjxYc5RnKG6BUhSnlb4S/1
	 nGkf+S40+xhjMDz/8XxKtZkWesjgvompT5fmA7w+nA5HzkBfdtdUD2U2okJrHg2kIhLVT
	 1enJkL3uuFpRUDTF7r0Q7cEl6Jowl8s9ZygFku2t4u1Yfs8DGLSIF8YOZshSJ7CM9cJ8I
	 mBA3Etn25jC1SqnhirQaTqM8yf3K6ZvqXH2shWp46yQplrYWXujxl5dI0NeQd30okyAyw
	 kQRJv016lLYieT6GPu6Bi01V9xjaHvwMjMfZfIzdXT7uboZ3h1WWqSd6p06MCFSVeyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602544;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Content-Type:Date:
	 Message-Id:Subject:From:To:Cc:Content-Transfer-Encoding:References:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=s2Rm/QU0kTDBzy8J/CmxXjgeH4qWdN10ZDDdKxkBJI0=;
	b=suxX0D0MxlBIUWh6F1aZeLhgcfpura1IWKkapK9j48rPCWKXsnkL3ceWJPI9LHSVjU6W
	 2zDhmqGa1Hmqo0X/OM+JBNIcLr57SohI0auuRm5GZrJ19HQAVQueQU6yZNIc/OiQeNflx
	 924IzbAWxrllC5epaKO7O1L2i2upearK35TAvs6hb8SVLF27ieAjZc2MORzkeV6qzUZw2
	 zawgPZ7H14Q8PGlyFEZao0UgIQ+dpTcWcWWP7d+2fvS4Xu032O/O6D9qwle8dXPRS3ChJ
	 hcl3o+whvpsPqr/ccPnJh74mRrDbUYk4w1rSfklNPOSJEL/WnC1VVa0M7csD2U6C/Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bPM455VG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.11
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012011.outbound.protection.outlook.com [52.101.53.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107B1606A686
	for <nova-gpu@lists.linux.dev>; Wed, 30 Dec 2026 03:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 107B1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bPM455VG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PUX3r6uV8EwOgCLiuyE12ALwPeSJqDV5n3b1R9Uc0rLjsP3KX+xu4IakMj8t3N8MadPT7U5LLQy3yqX5Oxqw1PXXgSLK1uwoEhg3Asew0DhUq/GQD+5qLkbKgUaUVDgKpXU12AmQH4UWr0n+SgyXrRyKB551nVvGxbxeYXOTF66fEVSzJFFZDUg/gCStu1egDIoSzbXBAGWAx6FWOwe1uVgiCVeUENoz10wmxxnu0D9yOg/dGsou2EA/BqROVKFzMGFWpFrQQ0n+qqIG5+b8jD7pSRZYAERVxa0A0Jqn6Fvt06TUIgkV1R+IXvvQaLfKs1qKH1oS3hOlv96UnUMcPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s2Rm/QU0kTDBzy8J/CmxXjgeH4qWdN10ZDDdKxkBJI0=;
 b=KoCDNKGlTjqaB0Wwk9YKVu+85mYudD7d3u8jh3s5xqMX1psOMmgRXIxFDsEuhlPLZOjUEMNC6Urt0Y1U2uKeIPx/RR3Ru3K8WhezTrMBGLrAd+DGAr92H18WRrxFBqC5xN/rAqph1h4cShcybTOEstZqubpW8rFMUaToLFKr8c9OjDj6pKY1jzIN0NNzHOMzPI48zeDl9M21IPLGnItDAURL3eRMF4WFZuSviA14kC8NRE7pm/I5f/qhiRd3CCur0m2KhIpa1jGhnEXRpcrS7zCfw5wjR1Q80sW/1AMAOyTd/rhREiL3Ltwvhkh7LkGyXDn/2fXnGP4psRIJRqSMxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s2Rm/QU0kTDBzy8J/CmxXjgeH4qWdN10ZDDdKxkBJI0=;
 b=bPM455VG98upILXkfqwW/DuH7xZYKxU7Auddho6nX5KRc29Hcz8MnEunH3MV9jGcKkmm4kU/6RWNcnE0YQ9sAgcJ7UrlLO9FQiNOy5Wu2ZnVT/ms4rxdl4Sf9wIOjOqnkTqNPNJJ/XDl/JtQ7DSb5aQTcEFRbKLECmhRZ56mu5eQ51BvdeS5UBZ5n7eM8770FXIUY2exweIPhj2iIbkhA2SKv89pqQJV1kqOofvSXZzKFrpbpD9glj6jRjdf6CSdTQh+K0LmPIWHz0wrWGq2Vcg2OlLjYT9gVE56sz+lMNZHtEUrSwbz5OVnEQ+knJNOwrENy9EtAIUtxw+jaEOr3w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SJ5PPFABE38415D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::99e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Wed, 30 Dec
 2026 03:48:58 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 03:48:58 +0000
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 10:42:02 +0900
Message-Id: <DNXOOSNPEYUF.1SAOBUJ600IVT@nvidia.com>
Subject: Re: [PATCH] gpu: nova-core: wait for FSP to become idle before
 sending a command
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "John Hubbard" <jhubbard@nvidia.com>
Cc: "Zhi Wang" <zhiw@nvidia.com>, <dakr@kernel.org>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <ecourtney@nvidia.com>, <apopple@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
 <zhiwang@kernel.org>
Content-Transfer-Encoding: quoted-printable
References: <20261229090952.3742729-1-zhiw@nvidia.com>
 <f7d72dfb-2f86-478e-9a34-b3c6c9c1a254@nvidia.com>
In-Reply-To: <f7d72dfb-2f86-478e-9a34-b3c6c9c1a254@nvidia.com>
X-ClientProxiedBy: TY4PR01CA0002.jpnprd01.prod.outlook.com
 (2603:1096:405:26e::19) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SJ5PPFABE38415D:EE_
X-MS-Office365-Filtering-Correlation-Id: 0748ee09-9217-4fa0-bfc9-08df6627d5d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|261223233116899003|10070799003|366016|23010399003|1800799024|11063799006|5023799004|56012099006|4143699003|22082099003|18002099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261021135927099003|261102123227099003|261022075727099003|261022105027099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gGZjl0TOm/itzN8AhZ3TwWbpuDS+pK6fBqLa43pgBqE+zRZiDnr4PUsh2Ls6w6k84SOkpfqM/XQtukZbhT6B+ri3t8HjGRZ7zf0/Fsfd/xObIkY+NL34tZj/fnwb8m2KmO7w0B2S4AMo0NPXFNP9Xvbk+PokZa+dZADiJEO87cO4krZ24AI+OaiJd90XIG+aeALh3l4ou/5jiohNu2osTa12X8QJ1Hc8n/1SrmvMJfPYGBuuLj1SN51DU8ZNY27dypdoB4ohKfOIOrJS2Gin158I0Hv9E9GwZopE4GDcPllG77DsppBZiYwpP1l0Zr5EOreOHLxhuVwvxcs+swHNQt4WJacjNZzp/dzeUgsedf27QSYlq/G9RshUDq1mcx4alejlNAL0YLoSWjAZ1t7YWd/UOa2deS6BwQy+7eb4zow8VCXeUJa11JkPMZ5rH45MJx4cDuOJeWKcG1u3T2qnRSVfdN6AT5J4yDm70tqL2btTVfqDZY9KEzd6LSReCME5W+kQLR3nILpJyPjVKVy2/skaKvNvrwIJbs8e3Mdkgig4IFlU5FFHlOorcdfzrCV5z9JgMb2D96f8iSqABi5cGbmOCCbVc0vT8nryZLvCwECtH2MRZfI+W++A9h03nJrLvk7uC8yEjQC2Om+I/q56ZkKnZ2F5Wb0dzSiSqlaWuL0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(261223233116899003)(10070799003)(366016)(23010399003)(1800799024)(11063799006)(5023799004)(56012099006)(4143699003)(22082099003)(18002099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261021135927099003)(261102123227099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NUJQdXpVYnJNK01ZWkIvZzdwd0pQRThGYXU1d3NRZzhxeTFnankxaDlJeUxz?=
 =?utf-8?B?eGl6bWU5QWl5S2hxYTM3T3YyUnNjWmJKRVF2ZHdHTjFCeUtLaHd2cDF3Tk9O?=
 =?utf-8?B?MTNkN2NjdTczeUZkcmtyQ0trc2ROY29wNWFXenk0N0VQSUNqWDQvQnZ1WjNp?=
 =?utf-8?B?WHVIM2pEdVIzcTBEL2ZwWnJMMm9weEsvdGtvZGg4cmtTU1hURlc3VDBxTG1B?=
 =?utf-8?B?NGlFSFN3TXhBK3hKWXl1cHRRRUQ2VCtqWG55WSszdXpFWjdzUisxUzNKek4z?=
 =?utf-8?B?RXdKU3JyRExNdk1mb1RyOGxJRlBVWDRGK2VJQlRUamtaUHN6NHI5cm9ySlZK?=
 =?utf-8?B?Z3U4QVh6aENFYTRyVGxOVHhqY2dFUVV3NVhkWGZ2M2t5ZlViY0R0dC94djZn?=
 =?utf-8?B?bis0Ri9DbTdkTXczZzlTUEFrWFZsWjVwdjdZOHhycmZIcldkbHRUWjZaYkds?=
 =?utf-8?B?V3pCLzZiMkVtS2RQSW5mTnJnMlZIVjl5R0ZyaGVObUtwbXVRME9yS3oxSVJj?=
 =?utf-8?B?L3FWLzZZM0p0d0NCUkhROWhHYWp6QzdJdWRXWGRsNGhhcnBscDBXMXJNZGFQ?=
 =?utf-8?B?U2VQNjFvYTFXSXpINTNlK01ObWRrN3N0THpxVmdQMW5UZ2tGWmhZcExVeVVG?=
 =?utf-8?B?THRQakF2S0tJS2c2Z0hwWC93S0VLcWVxWWtER01PejUzdUwvb3hVNmFidDZI?=
 =?utf-8?B?NHRQd0p4bTY4YWtZWWV2UWhwMkVqaGZGdTFvMURsK3BsbWxBalFtYTRMTmtj?=
 =?utf-8?B?Qkx1RlFoaXF4M2x1WGxmVlpYSkxWaHZvU3RuU0Zrbzdod0lvTWoyOVAwWWNk?=
 =?utf-8?B?MDJiTllUMGllSVd2aHRXNjErcDYyR3U4Z2Iyc2k4VHMrMldpdEJYY2FvZGlu?=
 =?utf-8?B?c0pHYmlBZ0J1djl0UU51OUMzNHZaUXgzL1l5RmJhWGJMVHdDV3hIS2FRclZ3?=
 =?utf-8?B?b0VxL2FUc1NWS29XU2R5blQ5ZHRHRFROS2dlWkRUcXlBY3h6OS95MVNpOVl5?=
 =?utf-8?B?cTl5NTBYTlZaSEtLSUM4Qm9zanp3SmJiekRGVlJEblBYUFQyQWpvWGJDTVdZ?=
 =?utf-8?B?TlYyYUxKc3VDY0pKWkI4K3l5bUpxTWRhNFRQMm9DZVlldGRyVUhGY1pVaWFQ?=
 =?utf-8?B?c3hnczVSUndmSlFNSUFQUC92ZEkvV25OZE1HUncrMXNidkpKTlFzRVdYZm1D?=
 =?utf-8?B?eEdwZnBkRkk2eGxvL01uK2pSUllzd05HdWNuTk9LNzRYZWFWTWZCM2JOUFNk?=
 =?utf-8?B?a3Jla1pybDEyeTloV1p5Y2VYS05jM20rbUZOUy9mbUpjU3pHTUxLaTBIMlhn?=
 =?utf-8?B?Tngzd3ZzTjV3dUc5cmtOQXRaR3dSR29saGl2UW5QbmlENTh3UUQyVDQrYm1q?=
 =?utf-8?B?SXVUTWhjOFM2TUdIN1piYUI0UjNXZDJqcmZCcUxBVkgvLzhJclZUYnRCWWZo?=
 =?utf-8?B?Z2NTN3AveS94MjF4d1FYa29oSXNyUk1lb2hPdlk2bEUwYjFPQy9pR09lczJJ?=
 =?utf-8?B?WDFMb0tHOWZCbHI1QmNSVGNxeFI4eEdLbC9nUEJ0N2V2dHJXdGQ3cXhBWWoy?=
 =?utf-8?B?VCtEaFBqeEY2RGltZHdwT3V5ekQvSmU4bkIzeVJtUVpaMUFUanhzK0ZNU25W?=
 =?utf-8?B?eDQ1WTFaaVlWWmtENWFIT0NlemtWZ2pSOTFQVExBejgzN0tRYUFpSmJNMm9u?=
 =?utf-8?B?enlzbGplZzdEWmhpeXJOUGlVT2k2cURtc1JlT1pjaEZ5dVVqWXRZTkltSGht?=
 =?utf-8?B?aVM2Y3BROTBlTFBvNnB0aUJYNkM3RXEyWXVqM3FKY0haZk1ZTllFYmFZRTdU?=
 =?utf-8?B?Y2I3ZzlTRGoyNi9KZXlCbWY5QUlCTmU0OTBqZklPV3ZyUXpEUzY3L3BFam03?=
 =?utf-8?B?anpMMmVMRWZhSjlNRUd2Q0hhRTlMTjJxak13WERoUm5obXlQS3R6UWptY1Y4?=
 =?utf-8?B?dDdXSlc4ZUltNHlBa012QkM5eStIZTVacnc0Mm9iVG1jd09YL2tmZWFXN1NC?=
 =?utf-8?B?SzFrU3FSNXFEN1YzNmZJY1lnS2JHcUlvUGozMHdLbmkxUlhSZ2pyR3ltU1Rt?=
 =?utf-8?B?bWZiazNiZzRaWUlFNEtMRG1OUXpEK0VtdkZBdkRqYmZSSTZBbUVJMUN4c2dZ?=
 =?utf-8?B?MnppMTZOVW1QZmh4SElYWGxrTVpmd2FQek43TzVGeFlhRHJQcEFUb2Y2SzRN?=
 =?utf-8?B?Mnd1ajB6NGp4U0FmbHJ2dFp0VmUzTmRLOHJBM0FWN1E3bW9XaTlZK1Q1TFhn?=
 =?utf-8?B?VTFmU3lCcS9yaThzNDVmZ3BsbTJBRW1ITS8ySlVreXV6ekpoUXhBUlhyWWY1?=
 =?utf-8?B?RDVYYkl3dXdTOVlIbVVrbWVCSGprQk8yRmhDSGgvbEVEYmRVWXZGL1RTWVFj?=
 =?utf-8?Q?F53GmPmf9YYBxFyY2NJ8mHtETfLg/nWkjIAq8yO+IRkyx?=
X-MS-Exchange-AntiSpam-MessageData-1: avLMXWErCZCxhQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0748ee09-9217-4fa0-bfc9-08df6627d5d9
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 03:48:58.8856
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tOD3a93HT6Wks4SmVFxYezmqdMIfNebr1eLa5BpNW+7R9COdxZOMJ20LeHp0J/hpDD4I1hM4TZSU8jwOtMZw9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFABE38415D

On Wed Dec 30, 2026 at 8:53 AM JST, John Hubbard wrote:
> On 12/29/26 1:09 AM, Zhi Wang wrote:
>> FSP may still be busy after the driver has consumed the response to the
>> previous command. In this case, the message queue is empty while the
>> command queue still has HEAD !=3D TAIL.
>>=20
>> Writing the next command to the shared EMEM at this point can race with =
FSP
>> finishing the previous command. On my GB202, this always causes PRC comm=
and
>> (ReadVgpuMode) after CapsQuery to fail with error 0x202.
>
>
> Hi Zhi,
>
> This sounds reasonable, although it would be a nice touch if you could
> more precisely explain the steps that reproduce this failure: who does
> what, in what order, in order to get into this state? I can't quite make
> it out from the above.

Zhi noticed that while testing my clock boost series [1]. Agreed this
should have been mentioned for context.

[1] https://lore.kernel.org/20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.=
com

>
> Basically, nova-core writes each FSP command without checking that the FS=
P
> is done with the previous command?

Looks like that's what this patch is fixing yes, so we should merge this
quickly imho.

>
>>=20
>> Wait for both the queues to become empty before writing the next command=
 to
>> EMEM, as OpenRM does.
>>=20
>> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
>> ---
>>  drivers/gpu/nova-core/falcon/fsp.rs | 16 ++++++++++++++++
>>  1 file changed, 16 insertions(+)
>>=20
>> diff --git a/drivers/gpu/nova-core/falcon/fsp.rs b/drivers/gpu/nova-core=
/falcon/fsp.rs
>> index 8e1236ae83e8..058657eaa4d8 100644
>> --- a/drivers/gpu/nova-core/falcon/fsp.rs
>> +++ b/drivers/gpu/nova-core/falcon/fsp.rs
>> @@ -140,6 +140,15 @@ fn poll_msgq(&self) -> Result<u32> {
>>          }
>>      }
>> =20
>> +    fn is_idle(&self) -> bool {

This is missing a short doccomment...

>> +        let cmd_head =3D self.bar.read(regs::NV_PFSP_QUEUE_HEAD::at(0))=
.address();
>> +        let cmd_tail =3D self.bar.read(regs::NV_PFSP_QUEUE_TAIL::at(0))=
.address();
>> +        let msg_head =3D self.bar.read(regs::NV_PFSP_MSGQ_HEAD::at(0)).=
val();
>> +        let msg_tail =3D self.bar.read(regs::NV_PFSP_MSGQ_TAIL::at(0)).=
val();
>> +
>> +        cmd_head =3D=3D cmd_tail && msg_head =3D=3D msg_tail

... and it would be nice to have a comment here citing the FSP queue
invariants that ensure this cannot race.

>> +    }
>> +
>>      /// Writes `packet` to FSP EMEM and updates the queue pointers to n=
otify FSP.
>>      ///
>>      /// Trailing bytes shorter than a 32-bit word are zero-padded in EM=
EM.
>
>
> Let's update that comment documentation to reflect that this can now fail
> with a timeout. I suggest this:
>
> diff --git a/drivers/gpu/nova-core/falcon/fsp.rs b/drivers/gpu/nova-core/=
falcon/fsp.rs
> index 058657eaa4d8..fd4485ff32e1 100644
> --- a/drivers/gpu/nova-core/falcon/fsp.rs
> +++ b/drivers/gpu/nova-core/falcon/fsp.rs
> @@ -151,9 +151,11 @@ fn is_idle(&self) -> bool {
> =20
>      /// Writes `packet` to FSP EMEM and updates the queue pointers to no=
tify FSP.
>      ///
> -    /// Trailing bytes shorter than a 32-bit word are zero-padded in EME=
M.
> +    /// Waits for the command and message queues to become empty before =
writing `packet`. Trailing
> +    /// bytes shorter than a 32-bit word are zero-padded in EMEM.
>      ///
> -    /// Returns `EINVAL` if `packet` is empty or too large to address in=
 the queue.
> +    /// Returns `EINVAL` if `packet` is empty or too large to address in=
 the queue, or `ETIMEDOUT`
> +    /// if the queues do not become empty before the timeout.
>      pub(crate) fn send_msg(&mut self, packet: &[u8]) -> Result {
>          if packet.is_empty() {
>              return Err(EINVAL);
>
>
>> @@ -154,6 +163,13 @@ pub(crate) fn send_msg(&mut self, packet: &[u8]) ->=
 Result {
>>          // Update queue pointers. TAIL points at the last DWORD written=
.
>>          let tail_offset =3D u32::try_from(padded_len - 4).map_err(|_| E=
INVAL)?;
>> =20
>> +        read_poll_timeout(
>> +            || Ok(self.is_idle()),
>> +            |&idle| idle,
>> +            Delta::from_micros(100),
>> +            Delta::from_millis(FSP_MSG_TIMEOUT_MS),
>> +        )?;
>
>
> Now that send_msg() can timeout, let's add a log message to the caller,
> so that we have some hint about what failed:
>
> diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
> index d4232b695455..48263a36f1ab 100644
> --- a/drivers/gpu/nova-core/fsp.rs
> +++ b/drivers/gpu/nova-core/fsp.rs
> @@ -504,7 +504,9 @@ fn send_sync_fsp_status<M>(
>      where
>          M: MessageToFsp,
>      {
> -        self.falcon.send_msg(msg.as_bytes())?;
> +        self.falcon.send_msg(msg.as_bytes()).inspect_err(|e| {
> +            dev_err!(dev, "FSP send error: {:?}\n", e);
> +        })?;
> =20
>          let response_buf =3D self.falcon.recv_msg().inspect_err(|e| {
>              dev_err!(dev, "FSP response error: {:?}\n", e);
>
>
>> +
>>          self.write_emem(packet);
>> =20
>>          self.bar.write(
>
>
> Admin note, perhaps more for Alex:
>
> This applies only on top of the clock boost series, because patch 2/5
> there changes the same lines. The missing wait is older than that
> series, so this fix could go in first, based on drm-rust-next, with:
>
> Fixes: ab42c32347ef ("gpu: nova-core: Hopper/Blackwell: add FSP message i=
nfrastructure")

Agreed, we should merge this before the clock boost series to make sure
the error cannot be repro'd during a bisect. Zhi, can you base v2 on
drm-rust-next?
