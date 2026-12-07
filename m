Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796607296;
	b=PMeg5FT97L19rYCCyauZFHcp+7cr7JU48wAQMdVATeNZAy7k5xkAFOIs2oYIUmcQ8Y44
	 oYdXM+q6Ho7h0MnzA4Ovu+ilM1/sHH+hbdZOmJd6nTOM73wWW1gb6O2eaBlDPvLOc/1sq
	 fukSLX1Wyons2RNVxE9i85E9Az4YSfBIww7tnbTuSeDv9SLitIpGbJJvyZsuIecvfcPId
	 bLaZGvm86nV6U4jkzGXhDhBydIywxzNHIkzlUUBf2zC0AMcTvTfWmOxENWbh4w4X3YW4w
	 N13XqL70QMn3eXHlgpHdsbftyeuJhs3SFpTOpHM5S5NrH6+kkolRTBd7q1+zvKtkFUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607296;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=7n2K6gj/4QVinTIy7aFfMePHzkIj31H2sfjVJQUPMWk=;
	b=1L0OANaTIPxKjkH7lXikmV7QABYJFoQPTgdp7gFcjSK2I6hwdzgicMGzNOnXdhc5vWzC
	 G3AMaV+1K7/tW6IQ0OCtF9BgxzwGN2eZ6c3ZKf265b1fEm6u7tzyxpHWbhwA0Losazobn
	 HAGGouszuOi9FHxct8vjBWNbls+VTIPlv85nwvGLIq3ut2QOkwpKpqB7sFG4HLETT7Epr
	 ey7WONcvZ96/2kXOOpPkuA9uWCui1w4akT4zYLxvkuMnBI43di6LLzb2VttUE60k4RBKI
	 yZSxBnzj9+KjCyKpqJ0T6XYsckjQbxTtaWozEJ5UCdkW/bbLFgTP7owC02T308YhJPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SuVdOqXm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.38
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010038.outbound.protection.outlook.com [52.101.193.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7661D606A324
	for <nova-gpu@lists.linux.dev>; Mon,  7 Dec 2026 01:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7661D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SuVdOqXm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o64aboLyp7zTKwstiSMrsVVu7Kf+JyTVf2QXPS/swiKXJic2V9DMUP/5WA7H0mVbZSCMKdEm2Nd1ACtpr8P+pH3Hiq52ThBIiD4mkZsVTAdxJO9IKemUH2K2/Ft7P0n+IusLSsAXmYbqKbjUyTU4ZrLAd+UdWbfODL9Pd7+xedX99jE4sG4eTFPw819LWC6HXFSBYMQaya5TR/Gb7cfwg00elOrLzQYR5iyAABDh7kl3ss6OVSe14bQc7LYtu1Gm3zkoPl0cw83zQFRQm0bVMcsPTA2GQi3al2QWAYBnMezAhA8Wb1Bzwl0MFnVUjHz7FpPUliXkcyagwzXTzJTBGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7n2K6gj/4QVinTIy7aFfMePHzkIj31H2sfjVJQUPMWk=;
 b=i+fphXGGIbE5GlKlJm7c7qPKUe61y07CpxTrHlEUXXCupNWXm4lQQXn2cRL6rompsTsylmRns9qKhWa9EAFneJx/9MsOvA1TH1PtXYu0dzgB0ml6EjctBkjPYbaSoorXPkSij+MbYTg5odvf8sDYUPAvI0KkvJdvtPDKtielNR1MI7iy2bpafdhJXNUXSFgh6OpHFxtQ/w9a2trFc7hr3Hzdr7ftRYTHf6FGcmZylLOw+NizhJcalMQ5S8EMipwbGMIGi+47pdsMLTuGK1tscrxXqJnaLlUtD+VNKX3X8NOYPM8b4kzFD/xvomfB+00cwpitQylryz6AyGncM5hcwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7n2K6gj/4QVinTIy7aFfMePHzkIj31H2sfjVJQUPMWk=;
 b=SuVdOqXmxR0fR3XQYvXntVP4BrESyDov7EGZTA2tTvsK99/lJQdI4vD00YzMztyoD+Rk7Sl7fdunJYUofyLNHXTsDPIQEkrsW8mzHoW28cDRDmP4UL3iNGxfmcBIJzBrjK3n67kSNFzpBxxY5GWUZ2fJqd01kdOrq4KFJSqfWQcnxQmiiJ15t+wAFwyYBu64YZzsc4G6y2Rv8NBdyJ8SNFDcIdiZlhiHPBZUwLb+kKjd0lEv8CYrlNCwhEVXwsrGbkybwxBEMDSE+kJfgEPs8i0NM2NMLUPUnSCoL6W1dE4JzXBmzWTdUodDlVh2VvMrdw9PJRrtyiowfQ57QzgTxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 MN2PR12MB4189.namprd12.prod.outlook.com (2603:10b6:208:1d8::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 01:34:50 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 01:34:50 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 10:34:24 +0900
Message-Id: <DNE44F620LXC.A2OBQ98DK3QM@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 1/5] gpu: nova-core: fsp: compute the FRTS offset like
 OpenRM 615
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Benno Lossin"
 <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-1-17164ae87e31@nvidia.com>
In-Reply-To: <20261204-r000-followups-v1-1-17164ae87e31@nvidia.com>
X-ClientProxiedBy: TY4P301CA0010.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:26f::8) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|MN2PR12MB4189:EE_
X-MS-Office365-Filtering-Correlation-Id: cdee73bf-9018-4d61-cf9d-08df5402490d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10070799003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	P63BP2OCr3H9oW1QDWzfIi3ojzsoPUvH4ZP95Y6BXecnaarWvRp0iWWbCr/sPLj/XaD1jKlF9uFEzQcS4Kk2ysloXORO/xqDAL7HCExK7EYdbzPdAh6Jui4fSlw6ORPyrmWhYM4Q1F6/KXJ/gU8yxLyocWOCB9T7vAxi6+tLWtFKRr3M1mgALaeMFdf8Tkk8DlXxPn49pTqCDIMHNK6DkNt3yUe5qnbSGAicksEq9sMGK59juPBK/wGV4FNOXSTgHxGhQ1QQkgo9+3MgqHyAQgYo5rrnelyL7iTdWtN3XV4u2olKiaO/Vh0+ImAkUiAvUEQbUocG4zb8vHhfIDhLGatfOCyMmwFOR8T5KSULZ7+JmZq1a+zmw+k6vnqiTVysjsv70sUZP0N4N3/MU9DBSJkuknZbEJmJC1G8IGxaPYnyNx3H/A9S1HOmwuBHyH4w7qHelx5rpciklAhcEqoj07oFjg+yd8buM5XrtxQcfeqQ9c7IZ7Z4PMz6dQXwucJLeGXekyEgVkiyWpsJ1O3iIktdft4i+dtm+n5dKVTxVTxUKLVZfHPqgo1BhEoPrX9JHgmtGXp4oH/QoaBcPhvOQbJnFaHQmCg33RNd3PMZlRi8fVREkng3ffgWTGLoemEb35xtAQVoiVvLgqPGo0CSQhGI19PC0P80+h3XK0lsO9w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6413.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10070799003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MGtjQlVwb2FramgwREswaUZieWw4N1BuS2hZQ1dwanJBUDNzNS8vbUNoSnlG?=
 =?utf-8?B?RWVqN1NxeS9vME05YkF6bGc5RFlYK0VoYys3bzBjQk1SUmhucDU2S0QzWHE0?=
 =?utf-8?B?c211UG9FYno4eWhMQVJmWGtuRnRsUENnQndDQUQ2dGh2VS84TlFBMVZrcyty?=
 =?utf-8?B?b2NqVllUQW0vSlVhMk1veHdPZ1Zpa2s3YUNQUE9RUEJYdVdTL1N2RXhYWW5i?=
 =?utf-8?B?WlkxUHpZSzNpUGhhQk5wU2JNaGhrdit3WEtDS3NWeSszYlBnbEZpVi8vWEtp?=
 =?utf-8?B?QmFYSGQrR0RHZlJaZUhwWGxRelp2bGlOa2dyR1V5L3ZZU0R5UUVuOHVhVDYx?=
 =?utf-8?B?R2ZrTWw5VzArRDFIU2x6a3BDKzhXajZBVFRWY2dPQzI3V3RrWEE2NllsYkUr?=
 =?utf-8?B?U285U05mdkxPMjdRY1A3OXVMM0wzZElEU1JtMWZyMENldm9PT0ViM1BnZVJs?=
 =?utf-8?B?Njk3eXVrRUNPZW9najRjWjVwM3BoUkJVZ05XZjFFMk1CcFBKWnN6WS9ObTNP?=
 =?utf-8?B?bmJHYVB4SVRqSy95L1l5dDBna3lWMlZpQ3RWbVlOTWlSV0Jwa0w3d3JWTWJ2?=
 =?utf-8?B?bENjUnpIbDVJLzdUNTVMR0hrS3kvMFQwNUxob1k4eGN4TC9vakUwRlBLR29K?=
 =?utf-8?B?OFZBZUg3RGhmNkZYQkxwT3VHNmRiOHhxRTI0MFJXUmJjb3pUaXVnWkh1SnM2?=
 =?utf-8?B?T3pZTFAyblBEYVBuTUp5TFlncFlldWxzUm8yeFFHOUE4SnRxWEtJWFdRSVh6?=
 =?utf-8?B?enoyT0FFbjA0U09BSFF1SktTZVpJRGRZNWFuYTJtWTVTd3NnWFlrUElOZEpR?=
 =?utf-8?B?T3VZTjByOFh5ZTZiRzRpVEEzcjAzbjF5K2JENFZMdU9pRTArcWFVTm9UWmM4?=
 =?utf-8?B?dHVJVE5STUZFK2pIQlBEQ2JTdGN0SkR2UkduUEhtZTJySmZCZU5PSU5kMEgv?=
 =?utf-8?B?cVZtSVY2VEdNeWN5NER2eHhUcEtIb1U5QW04VGRQNDVsbWJLUjBaSDNSTDND?=
 =?utf-8?B?SjhEdWpvUXNib1JHT0JyVzN0S1RsTng5ZTVDZElHYXZOektJTnRrejN5bjA1?=
 =?utf-8?B?OVI5K1NYS1g0cTR0a3BkSnpWMjRaQWo2blZWdG9tOWNuTXB1WitPVnl1Ym9y?=
 =?utf-8?B?SWVPZjA0MjMxbkdSV0JpaXAzUFZjS05LcHdKT1VOZXFNV2JNa212WnB0KzRt?=
 =?utf-8?B?M2RnQlplc0VBelhJWGNvaEpnWVYrVjhxTms2YUJKdnhwTUZOTGMwbjlNOXVm?=
 =?utf-8?B?THJ4KzhXQ25nVW5GUFE2cHlhdkFjWFJ1alJ4eXZyS3pzSjRSZ2s3R0hKdWRs?=
 =?utf-8?B?UER0cWdKcnNtdGtibW95dHYyWDRDRjJhcThHSjNtdzRzUEUvOFFRVFJuTHFM?=
 =?utf-8?B?NmRZVU1wdWplTjIyYVllb1VpQnorR3EvQXBhZlFNZ2gySTg4QzRMb0hUTFpi?=
 =?utf-8?B?NWgzb1crbHZwcW1samx4NXV4cmkxaFVYY2lLNjdDR3Q1aW1NRzRsaE9abDlF?=
 =?utf-8?B?bm5hd0t0TXhzdktFRFFNaldScXdpclFEUW90RTVCbmZTaWVZZXIvd2xRQitL?=
 =?utf-8?B?VTB6aGJGbTk5MTg4T1B2NnpaTERPYXBaeHpnWG84b0VSZ2ZpZ3l2bmxZblZj?=
 =?utf-8?B?anNnTDZXZ3krcUk3UjUwU3VHRHRKNS9Rd1ZvMHBIR05HeGFJdzUyaWdMZGgv?=
 =?utf-8?B?QWMxRFV4SDhmNisrc2NzK1FNamVibTRSZVNMeXdSQklPYXdhWHZXRE9KZFJn?=
 =?utf-8?B?ai80WjlmSXdyRTBRNzFQK1hjSUsvNlpXM0Y1V29wZ3A2Q2kwbEtDYmtJVXFU?=
 =?utf-8?B?T3laaGYxOFBTNUN1bUJ3NXJsbmtMUXZJcEdMZE5hVnEwT2YyM3NYTENzZTNT?=
 =?utf-8?B?bmgvakQxUTFiQlE4M0VIUnZzZUIyQXlMditXR1pFVzJTciswRHd2SVczTmhO?=
 =?utf-8?B?eUhGcDJpOEx5eUxwSWRTS3JwZ2Z6Z05tcmY2YTNHOHFFRXlYK0JPeTJFYmd2?=
 =?utf-8?B?WVJzUFZEK3hacTNEZmZudGtYaW5mN3hJdGU3VHg2cjZDVmROZTgwN2swZWxJ?=
 =?utf-8?B?WHY2cnRFaWE1U2RlNTFNK1hBa0FKVEw3OGpZeWdXbUVVTFltalJDN004TlBp?=
 =?utf-8?B?SnJCaVAwM3dRQjJReVNhTVFzeGxUOWdwUkIremc5eVNkbzZkSUEzcWlvNDZm?=
 =?utf-8?B?Mi9SZW1UVGJsNWpTd2NmelBiNFNDUFFjckhqbTdpeWdQL25GYWNXVDZrRjRG?=
 =?utf-8?B?OVdlUUg1b3pzUWV1UmY4KzlzVVlwMjRRRmlrRVJ0aWV6Q3JMa1ZRNjJyaTJ2?=
 =?utf-8?B?ZktETXJWazU4Z1ZTc1BEOEZPNHIxS2ZtVERYb2Vwbml2UmZMN01GRHZpQmNN?=
 =?utf-8?Q?BZEsBtREU8m5yyGYuyKCrUsNPUflHBAPR1kU9WZ7/Je36?=
X-MS-Exchange-AntiSpam-MessageData-1: e0zyxVEU6IF3LQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cdee73bf-9018-4d61-cf9d-08df5402490d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 01:34:50.4363
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M/Lm1csglZBk7FSTvXNjwHDrWwm7xuhTgS2k5rKYGW195Gjj4dIrY5jfRE32ybgAejr9UkxA/NFhb6kQXjNrTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4189

On Fri Dec 4, 2026 at 1:16 PM JST, Alexandre Courbot wrote:
> The FRTS offset sent to FSP is still computed the r570 way: an estimate
> of the memory reserved at the end of the framebuffer plus the PMU
> region, aligned to 2 MiB.
>
> OpenRM 615 (kfspPrepareBootCommands_GH100) starts from the 128 KiB VGA
> workspace instead, and aligns the result to the 128 KiB WPR granularity.
> Do the same in Nova.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/fb.rs            |  3 +++
>  drivers/gpu/nova-core/fsp.rs           | 19 ++++++-------------
>  drivers/gpu/nova-core/fsp/hal.rs       |  4 ----
>  drivers/gpu/nova-core/fsp/hal/gb100.rs |  6 ------
>  drivers/gpu/nova-core/fsp/hal/gb202.rs |  9 +--------
>  drivers/gpu/nova-core/fsp/hal/gh100.rs |  9 +--------
>  drivers/gpu/nova-core/gsp/fw.rs        |  5 +----
>  7 files changed, 12 insertions(+), 43 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/fb.rs b/drivers/gpu/nova-core/fb.rs
> index 5ceb7760c78e..4893a36d05a7 100644
> --- a/drivers/gpu/nova-core/fb.rs
> +++ b/drivers/gpu/nova-core/fb.rs
> @@ -327,6 +327,9 @@ pub(crate) struct FbSizes {
>  }
> =20
>  impl FbSizes {
> +    /// Size of the VGA workspace at the end of the framebuffer, in byte=
s.
> +    pub(crate) const VGA_WORKSPACE_SIZE: u64 =3D u64::SZ_128K;
> +
>      /// Computes the framebuffer region sizes for GSP-FMC boot.
>      pub(crate) fn new(chipset: Chipset, bar: Bar0<'_>, vgpu_state: VgpuS=
tate) -> Result<Self> {
>          let hal =3D hal::fb_hal(chipset);
> diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
> index 5976a1730981..23150b5f7648 100644
> --- a/drivers/gpu/nova-core/fsp.rs
> +++ b/drivers/gpu/nova-core/fsp.rs
> @@ -253,19 +253,12 @@ struct FspCotMessage {
>  impl FspCotMessage {
>      /// Computes the FRTS vidmem offset for the Chain-of-Trust message. =
It is measured backwards
>      /// from the end of the framebuffer.
> -    fn frts_vidmem_offset(hal: &dyn hal::FspHal, fb_info: &FbSizes) -> R=
esult<u64> {
> -        let mut offset =3D hal.fb_end_reserved_size();
> -
> +    fn frts_vidmem_offset(fb_info: &FbSizes) -> Result<u64> {
>          // As per OpenRM's `kfspPrepareBootCommands_GH100`.
> -        if fb_info.pmu_reserved_size !=3D 0 {
> -            offset =3D (offset + u64::from(fb_info.pmu_reserved_size))
> -                // This must be aligned to WPR alignment (128 KiB) and b=
e at least 128 KiB in size.
> -                // 2 MiB satisfies both.
> -                .align_up(Alignment::SZ_2M)
> -                .ok_or(EINVAL)?;
> -        }
> -
> -        Ok(offset)
> +        (FbSizes::VGA_WORKSPACE_SIZE + u64::from(fb_info.pmu_reserved_si=
ze))
> +            // FRTS must start on a WPR boundary.
> +            .align_up(Alignment::SZ_128K)
> +            .ok_or(EINVAL)
>      }

Patch itself LGTM and is a definite improvement. But I wonder if these
values are still firmware dependent. For example,
kfspPrepareBootCommands_GH100 changed several times in openrm releases
(alignment changed from 2 MiB to 128 KiB; fb_end_reserved_size ->
replaced with vga_workspace_size based computation). Is it safe for
fw stability to do this? Another part of this patch removes a TODO to
consider storing the relevant values in firmware TLV. WDYT?
