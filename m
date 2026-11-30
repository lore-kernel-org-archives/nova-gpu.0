Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796005719;
	b=Eb9lPr5Hu3XKyVFSH+fCQO01VO+PD4nvx95FO4M168yJfAIqDvCe+d/D2LYuqAJEucBC
	 8qCMz2bLNXP/M218QjsYgfIu3SCFa+LHKKKH6ys7QXfDf1iuZJORfq1BBDBvtvFU+UGBS
	 CWtq41deG3HIyrOW9Zr2ZPGJm9z9LTxMXq3RokabJxv5eLyaPpWkUoqV0w3hPjConbWVR
	 Uftr0gg+eHiK85IS6HDPrF6tNlZt2vbwxgX4adaqESZbLiXkAZBvwvmvVPc6KEq/ldn08
	 MHwNEIl3JRNJq8AX4NASZgS61vjS4h/m5bwKBnASji88qou0eYOuEbk0hXdTTc94FTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005719;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=3G7OsC364nsfoa6zYyRI6H4auprH0AlOMJcfqWXXLj4=;
	b=U8CCaZ4wivl7azJH0OtkotVogy3cvgros8zCkZSfCTQkItcQarJbOR4QZjVPokO5cIgJ
	 R6Wh46UYTRnpfwjrWAS1R4pQqAc8FL8c9MjNxUjF7RDQl6pWMx3YfBnEwYVARtgByM7PO
	 LLkbAOSmPi5YpIrHcBOrH4VyI81fItAsgWSKln33QtfFW0nhR7czXIz5ar+bqLsnJ+Nc7
	 ckO8QrrNkE/Am/R9eh12PJKoIK1UsDekS8SCuWyb8xltUNO+gklza9q5DEZq5L0rTCtlt
	 dNGEHwUU0fPSaRyMdtXrk3OVRx8CNVVE2t2R4X0tWXKIYFXZgj5Hj8ODoAtoPtw1rVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=I+o3ExH8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.2
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010002.outbound.protection.outlook.com [52.101.61.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA25F606A327
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 02:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA25F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=I+o3ExH8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UnB8neBNEUZ/nHjQhoO9CR4oV2yi+IWL1i95eVriKjcNNTiobqOIJlcHR6dFN4SO437CsSuyur8nCHaYPQvFYGKDcU5vPWOmpwUGWFfLt/WmLBU6pfyjpiVmkMDJeBHTdkmabQOxCaN4GBsThq9nB49cPQ79bLuo5oxG3aiPJLbXw63yUAl74cafLOIGb+MDF9R5YJc0iBSCAN0A/9rR8+JqF4EzHmSwEnbXFW4RQ9s78uIFFgS3p9BXrorg21X2UObpE8YZP4DdA/RMPYwmApz+BKBLcveTe7NrFJbhKF8W6+A8xp61IZYU8So9Ba7D5unS7wlH1lMQN+yGwuW3Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3G7OsC364nsfoa6zYyRI6H4auprH0AlOMJcfqWXXLj4=;
 b=sQ+TsWp1Wy0s5f2V9GUD2YG4vrCyMaBonnLgJleY0fdXNDe0fwPfh9ssVgU1VLCkHNgJPlanusM8iZ39EgJd2g60i7SV/awDlkEDXrt+QfNU4xt6r7R2Rylr0AOgX+QYDBwqHU+gCD13X7HmEQ+wuq9SRHrytYMTyO9P2YkCZXXsnBgDA4tJRg5EImGc8VGVRNNAkJDYKputfZT8hX0CUpEt+DoeSj9/V50m71mQNS2hPESHjutPktf2X91UnFb64SBsGlvRnnpJ/0tCwaoW6MVv0d4ASvRQgQthxuvd7SKA73Rx3wB7iqbR60OUw3bQTmMIdjQV9XxNTn8t2YU1Rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3G7OsC364nsfoa6zYyRI6H4auprH0AlOMJcfqWXXLj4=;
 b=I+o3ExH8aGMvLCZ1dE4y+MSU4CoPPoon/z3sWR5qKWLW130/4uOI/l0GP5QhTWdpO6QSxCC5C5TIrLjJvlftmr2xIzz/7010iuW2DERUwbbTvZXypDZIroi5T+04DXf2RVk7xEW+Q0DTI2Wob2nrxIJrH+fA7G81rx/0NUx0dn3j3+ogjV/g0Jciw6xt43w0/GkkWvcbjJfcGTcIMIS3QK9nwoXBDyS/BJD9Ym1fJawrrvvaYvcEkHbldbYopLgIh+oLt1crlUtzcmFurikkzlV3tDxiswSFyXbcI9sW+OxGvHxA8vCc/eFO6D/0xtGGsTM6e+tLjXzSyG+EzSEnXg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 EAYPR12MB999157.namprd12.prod.outlook.com (2603:10b6:303:2bf::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.14; Mon, 30 Nov
 2026 02:28:34 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:28:34 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 11:28:28 +0900
Message-Id: <DN86W0410K4D.TLAHUJXLMMMG@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 06/11] gpu: nova-core: gsp: logbuffer: make LogBuffer
 generic over its size
From: "Eliot Courtney" <ecourtney@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
 <20261130-nova-r000-staging-v2-6-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-6-afd079026a61@nvidia.com>
X-ClientProxiedBy: JK2P305CA0009.IDNP305.PROD.OUTLOOK.COM
 (2603:1096:180:12::11) To DS0PR12MB6413.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|EAYPR12MB999157:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e110b00-89a8-48e2-38be-08df4e89a206
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|10070799003|376014|1800799024|11063799006|10067099003|4143699003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	qTsMg7ACWpsjTe9XY+t0We77C/reUP5J9PqR4s32twyrEq5CPIHvzHk3nvTN35lXM5qitxjPXQwLtqdyB5Kw082l9LU/eGkHvQcdbm/e+MMn3cqbux6ymrkZEVD8EqhB7B5jlCP67oO/wFMaHXrSNXIWbP0gKCW1q7sOJQvk5tMLZoHDPTk1JXLHeJxQwJIncOIJFbYhGgOhMzCa28Cl1kSppXFDfvfg7ppttL0izhONqS6xuhLszXMTRrxbtRzTJ3W4QLlIB6RMgnwvU1ZUy83gs4n2+m6vlKJ0PYaS4D2khw1T4ka/oaJkpMYJJ3S2afgn/wHUmVSYj6OpUWQ2qnJuwqkzVVyAFdLe/ok+gNq0Bt9I1bMJbmEPCqKL04LqdIHJ+0whn0Xn628YK12J+dolFaNg91xjf5JUs0F/zMpe1wHrZX1fxEI7Si5vDsGC4e4FBBI6UX01wNkTAqL2ycprft4/Nc2kQl+89h74rQ8xmr/uXosY/WAO84bB9BkJihAPHVh4iaSYDDPTC8VssPVDCXkpB8Nld/AgqF5Ik52QBOFllIPUpipB40oKl2k/GU3RisAlE9RUZC5VjetaBKqob6ppmMx/IPWZukkCz17WCk7e3hQ2+PrQQk1KGV2pX99kIC3/jcO882s3ut0nvLoj0DPB4emCuNL465DVfTs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6413.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(10070799003)(376014)(1800799024)(11063799006)(10067099003)(4143699003)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c3BRMUtaK3VlRWlEeEprQ0lHTE05eG52MU54YjNYNm5sQ1M3Nzh0VlNjcW5u?=
 =?utf-8?B?dlE4M1pRRWp5SXlTNTFvaGgweXA1SmY1Slo2WHRWS0lockVST1lKMVdtcDJp?=
 =?utf-8?B?dUhxaE1IRkFsbWs1MEpaaE9DTytRK1ZMYU56eWMxSjdpbkVDQVRsQUlVTk9Y?=
 =?utf-8?B?aEk4Q0RCNndhcy9HVUU3M2hacHFGU0EwMit4TEkvb2VaU1ZDQjJoVGM0SEhO?=
 =?utf-8?B?ZndENDdhempvblFqbWd5aVdlQ1lQTEtUNWpEU1JidDZpRmZBTng1SEE0YWg3?=
 =?utf-8?B?ODl2TTFyUEdEbjBTbDJBdG0zTGh5bW5uWTVvcHVrYkpqMHJRd2pNU3RMbHph?=
 =?utf-8?B?ZU4rNkVIcEVlMXlnVk00S09JME5xZHU1RFpscUMvYWRKekVuYmlyTVRFSU9K?=
 =?utf-8?B?WjZVUXlTdFVYa2wrRllsakJLblkvMzEwbmdRaGRnZU5GVHdENjRHSDRzWUo1?=
 =?utf-8?B?dHE2YWtDNGZFVWpaaHVQWXhtdy8zY2N1MENMekVBNXdTcWtkZVRIcXd3N051?=
 =?utf-8?B?djBEWmpuZmk2M2FaWEhxWWExalBRNzZYeWYvOUNhb3ZTV2FxV1RQbGxkSHUw?=
 =?utf-8?B?Q2p1VW9tNHJwbWwxVHRES3Y0WEh5dDdQWWZJWmU3U1MyNGdBOElraDdmYWdL?=
 =?utf-8?B?V2lvRS8rWVB4UmM0S3h4R2tMdG1Db3FOODZuTGhzVGlKL2xKcWVqSXN2MGhU?=
 =?utf-8?B?dmhQSFJNOHZBYmd2bHRQNFZDc09ua2hWM1ZUOVMzcjNJY2w2S1A1YzJTdHNR?=
 =?utf-8?B?NE00K2c4Qkt6dlRpK1pIdUUxYTVrajFnczM4ZGNDNzN0VGNxeDR0K3J4dG83?=
 =?utf-8?B?QkdsenFHazhkQzNwWlFJWksyM2VEaHNSN1ZUUU0wV3BZU2h0UThoQ1hkT3Fr?=
 =?utf-8?B?ODBzcUd2MFRZVVR6MDVOUFk2RTNrcVN0OVZNbldHTklkTm51OWFDUERzY0RW?=
 =?utf-8?B?SEJ2QTFvWXRJUW1aMTV3NnNaL2tHY0did21iSFBnN2xBeGNIMlEvSklkcVdr?=
 =?utf-8?B?WG1FMEZFYmowdlNwTDIrb1d4b0pwOW9TbWFwc2Q3MTkvM0xTYVRjRGNlWHpY?=
 =?utf-8?B?RGZwS2JaQWNxSlZMVFBnOEZZTEpNVWtLRFZCaXR5K1RFQmw4K3h3OEpDRHIy?=
 =?utf-8?B?Q1ZQcHB1K2RXSGl6a2JzamxkN05SQzNtSU51Q3YwVG5FdHUyVGlyU1hZWWRC?=
 =?utf-8?B?TjBmOGhLc3FwUXNqcW51WGpJeTJMdUlxMFJoWU54NDVaYXhWSk9hTnpSc3BR?=
 =?utf-8?B?NTZIMC9JLzY2a1FDV0kzR1Nid0lSS0tpSVNEUjRHcXJlbTR5OW5Ga1hIRml6?=
 =?utf-8?B?ZHhRdlhyR2NLOFBaV1c0T0c2RXVaUm1Bc0FZU0xEWnZyNkJOeUhqS0dsZVNY?=
 =?utf-8?B?Sld1SmRHWmxvNEtTVUtRVW0wbnBrdGdwMGJaamVsYVkySk1KYUNmYytkMFRh?=
 =?utf-8?B?blo0NVpxN2hsekRaWk82U3lVU1FIcjdsTzRQbStBa2E5dENjRDFxVHlDY3lK?=
 =?utf-8?B?ZTJqRlVqbDBUeWNxVWlTSEhxZDg3c0w1cGFPUjNMeXdTZVJRWGNsSTlYVC83?=
 =?utf-8?B?aVo4NGFiNHYxb25PWWVST2JhMEF0bVNpUi9RK1kwOVFaLzFFSXhYczRMMndu?=
 =?utf-8?B?dFY0LzBVZmxuZzBQdUd0LzBjRFdXVGorTWhESS9NbjljbkJJRkd4K0lsZFVL?=
 =?utf-8?B?d1Z3QUFuK0V6bjhyT0NQUUZVUWdoekQ0bGlzdEo0R1RWUTNxQndNRlVyaGl5?=
 =?utf-8?B?bHJNdXZidGhMam81RCtOL0FqUjI5SmpJZVFvb3ZNaDBYNHYxVkZHdS9OUWww?=
 =?utf-8?B?YkZBblczMmdxeUJmNGR3NnBrZy9IRUs1ckdSRFlIRmRIT0pYVFFaTlA3N09B?=
 =?utf-8?B?bC9IR09kK0IrQ0kwbUNiUUtOSVR0YS9RSGgwZUJxVGQvTnNmSzM5THl6RGw5?=
 =?utf-8?B?eU9UQUZ2dXhIZndBZCs3cXVZM2M2NWV6M25XNFZWY0IyNHRmdXlmODJxQ01m?=
 =?utf-8?B?WENhQks4U2VoTDBCQ3lkR0xUN3k1eDlPd29qUjRTejZwYW93UHU5cWFETTJB?=
 =?utf-8?B?b1orQXU0eDVyY3RYYko1SWhkRCsvc0srcXlPTlJ2a2d4OUwyVXlGU2pXZS9n?=
 =?utf-8?B?SmI1b09xcXhXcGYzNG4xWnk1VFJ2N2kxZHQ3NVJrRjFKNXdCYjNkLzdlb2pS?=
 =?utf-8?B?d1hLZlRyRkVHampGMmUzNCtwcytWVFpDTGZ1Rk1tT3J1NUYzRVUzaHQyUkRm?=
 =?utf-8?B?cjU2Ny92dkJFNFZ4eHgvL2NzZmF2SjFmT0NPU1BLL2FOZUhZL3M5RGdpdklo?=
 =?utf-8?B?K0VGZUhsdEthbkFGbGV3bjlxR1RPQlV6dGNxUUU4Z2RJckVsMkxZRmMyNVZM?=
 =?utf-8?Q?jrCFRUjoEyWZipvVO+rqwHR8cZdKmDRW3V0qlw7nnfp6s?=
X-MS-Exchange-AntiSpam-MessageData-1: 9oGh0YV24RN/Ag==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e110b00-89a8-48e2-38be-08df4e89a206
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:28:34.7032
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0fM06Y7usq6rOBrr7C4Xebo/feEGhvK1G8w7xpxMdpeL40XN6/OaURCOVFxY/W/Wfc0NeqrJ6izoPIccRAQxaQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR12MB999157

On Mon Nov 30, 2026 at 12:11 AM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The r000 firmware has more log buffers than r570, of two sizes.
>
> Make `LogBuffer` generic over its number of pages. An array length
> cannot be computed from a const parameter, so the buffer becomes an
> array of pages instead of an array of bytes, and a snapshot is copied
> page by page.
>
> No functional change.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
