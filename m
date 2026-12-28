Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798467930;
	b=iVbK71OEhzdq3582DoOmsgjZ463IgJHvGtGKl/+qNY5EEEnQMPZjNwaRYNZ4d8VzYPx2
	 UZnhWtav3gDxSGS4ixLW73rf+CoCeLXhcnSRIyFeKoRcdgRAWpMGA4tx0i1a4tksfP0o2
	 TKOW7msayZjZZI/vFB6v6wVVDMTli2EOAlyI457KhIvub5P/JoC0o0eVQEOW6brwqMTBH
	 8/z1i5oXNAUnrYj+l4IqRzDq/lJckw8C1+iJdhDYG8Pp4wcH8jvx56Wuq/PcBA26aMQVD
	 NjyTeBcuI7Gm/1838rL+jDtzBwHs1fUtpsGAV5W36QR4zLVRhxgkQCu37ymhNDmojUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467930;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=Uy2JcFu2RgqXhB9543ePa93pwO8HbZuTfMhRZp5Zc78=;
	b=cADxHAqreQMa1QACg3OyvICrPtUoIZ61dQQQ7PLu29moCbVYbHQjM1kNM5gi57jmavOh
	 p1E6BJqLFk/UYXjUuZ05sSueFZOXfqUH4GTIULQwFJbxN4+955WzZAFc07qBapKS9R+dT
	 iH4LYzXFakY8WRgrsi47yKrlImyXqdA/EECzDeFYimjn3FNt711YtAvEs2FZH0uTwaluO
	 CYHTYFyW6ypwqAWfP8nCizA5JfZGJrm00rG3rhmOjHp2ASH4IH+TOM20VqcC868D2RV4m
	 sXPZzUgd2epttewU2hoG2vzNqMezVHKO/DIdIehnUoqT0kvVbqKMZwH5eSsuTtNHxvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A62okJkl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.47
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012047.outbound.protection.outlook.com [40.107.209.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87BF606A6A2
	for <nova-gpu@lists.linux.dev>; Mon, 28 Dec 2026 14:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A87BF606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A62okJkl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v5t4h6M84CIZuoh4rFYzuC69gpgn58im///MfSodSZQlw50Cemifoajgf8IBenHmUKGHAuJnWY6onC/ILSMfCdiPf736L8Khg8PBbVQ7Pt4i0q6e+ZuuGNRJxnPODOwItL09KJzM5308GNFXWbRoM1ypzxTEMPr1mOhkf/YbAwZIUgiOYRd7NY5dbZqzWq2MHLQAsTD/q5SXnA6U5fRO8ZYRby+Ya/xrtE/CwTy+ChF2twnQGeSEKbY2AnXZF0hXrDL7ST/ZSmQ0H/ZKZpYkAXKI4qHKnZI0dBcmfqbcET+Z6YF1eZNMf/jd6VMpvitxIh6PdRN47x9U76WW3DtNiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Uy2JcFu2RgqXhB9543ePa93pwO8HbZuTfMhRZp5Zc78=;
 b=RucdmsdoKWS5WpVHJmQH3Xt3CM9P6/kDqr9yaZynjKiGQfadzoPsxKTwSF9cmz6zRjvYpV2Xqj36sQER0X4VOGwiWNxTzTe2rJUT6rt8Y4oYmNzlJ5vwLqDySbZ0p9ftttXdAT1LrN4ouVkHRPZJraVE2bZpSk8HRy9SFC+G+SsmFNBoH7G58RDHJDJvdE4XAATOMruoNChjg/9o1dS2Z343bfvaIn5exPeXfZfaP73ivYKq1KqLD0g60vo+Wm93NItIC3KzhWjJ/St+eQ9UjhgqA5jEOna/JDqaoknbv5evkLFOTDh9yzoEHXOik055CbqyD9/LQa5F83AfTlZhQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Uy2JcFu2RgqXhB9543ePa93pwO8HbZuTfMhRZp5Zc78=;
 b=A62okJklU62Gf2VF0HhOimHpykVaxsdsduipHlxbuSPtVUVvcw6FBcczFZvT/SS4oEXD/v6h4RHLr0kJhnoMApjfw2EuI+PTkvz+4s8aXoQaH9DRC9B80lyOgq3IZ/iSIOZzlfSZemwgn0YVplBRvHXh7Fed7071UPTm2d2ibjvIVYLBP1DHH8PqNyLu9bHv28DkJcksUR6R70W1/EtUSs6n4RkmB3SoU73yAs/5tbtnAVtUQ3fS3IomNLu2pIs6qZZ2cx8qdCJhhqRmN/2SV5Aptwu6jaVoBYHyVvV+qVuKqAsXqSuIt0DOIhzRciwZ46LyNYXkyxKdrRCr2coWVQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by MW6PR12MB7085.namprd12.prod.outlook.com (2603:10b6:303:238::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:25:25 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:25:24 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 28 Dec 2026 23:25:06 +0900
Subject: [PATCH 4/5] gpu: nova-core: fsp: add FSP command capability query
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-gb-clk-boost-v1-4-d420211c3024@nvidia.com>
References: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
In-Reply-To: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4PR01CA0109.jpnprd01.prod.outlook.com
 (2603:1096:405:378::10) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|MW6PR12MB7085:EE_
X-MS-Office365-Filtering-Correlation-Id: b04ed2fe-356c-4a49-b481-08df64ee69b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|1800799024|376014|366016|23010399003|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261021123027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	aP5ECO9nJjfs7nchHBO3AsEwb87otNa9egEYTD7qVOqIJUcvicHatKLsZ/8e8ZrS9FuRoCIULiIjHU0L4vd6R6JzyIQxLRPn4du/gGUHUKO5d95pWHs1Gd99jN4WXCbWwT+pORhwTyHWFal/6ETIJeD/RPegkPVSyyESOBzLy/3uBHOOx8dBeezatDggo1TYAkPw1dF8x+5MOe4pFVHmb1UBM5sUBN9HDYJmz30ybqXTiDbhvO8JYahPqhGceyPRJr4tHH3GbvQGVe5iqfi37c+pFUd9r5aQ+WCEa9Up6XcSEoQhrQvvBv5sYhXtkaYodv1KoHjvqyX/7xXGE+JKCymmgfY/UB1gOEnLy8PGquJX/W3IAYK6mhMispKojgLDE9ER1g1w3gY2fZXnLuiCWvluHuw5lCcHpmPerifS6MKlPp046klI8w+23l+m/sLPk1XCWMBaN3HBFAElP+w3/ydR+JhDnx7jcqh7I7D/AznuN2tltJUEW/TVNTAepEZ+sBFEHA7pX62mhISJDol1E8F1+st2oTMIFHnp71Wg6k9ACH9kZPCv4ZAXX3E7bmOvY4o7gxzIhtr9KRidj4PQwRMzYyxO63nh2wOPzkWyR/vRKUZfmf6Ku1WQ0WB/SLrAKEJ0NUL1j+CdEEf52+aPu/DpSK26tGDSc28YSAHkds8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(376014)(366016)(23010399003)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021123027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Wk90Qi9WL3VSYnE1QmxkT2E4SGJySzRjS2tzZnVZczZ4V3FpcW9LeUUrdmEv?=
 =?utf-8?B?WnFWUjhKYkE0c2J1MHhVUUYySVIycHhXYXFhMXBlbVRQTXBKWUlrNXgwMmpQ?=
 =?utf-8?B?UzJUUkF6TFNjUmVRbldiQzlWaWkrS2JJVUlFRzVTcTc5Z3krbGtvYldBK3Ba?=
 =?utf-8?B?RStlOTRhc0hLYnJQQUtubzE4WmdKRjdOQXNTYjRTUGR3L1p5VEQ0VHRHUEIx?=
 =?utf-8?B?T2NjZDFRYktBWFlMNHVQYzlUV3QrZ3JXK1RMNnptUkVqWEdlRzdvdy90VGR0?=
 =?utf-8?B?ZkJVa1VweC9qbE5oOFIvTTc4QkpEcExBNGU1K0ZDdUF6Nk9JYURpSzVFa2dO?=
 =?utf-8?B?SFRmL1Eyb1J1RWRPSXRIdUdQUjk2R3hpem9uTklZald6dXlwSThYMklxa1pM?=
 =?utf-8?B?THRJNjhiM3dJV1B3M2oxTndSNzNhdUYyaW0yMGE4QllPSFhtREo1cE5KTmp3?=
 =?utf-8?B?cXJSVzVzT252MmpBeTBHNWdwMHplbEwybGU1ZUhwRWhURER5Z0kzR3RPM1hI?=
 =?utf-8?B?ZStjZDBWU2tUb2ZUQ0d6a0x6Tk1HaHpYbzNpMm02YTlSVDgwVWlIeWQwUWVz?=
 =?utf-8?B?MVdBN0xNaG4wSFdNZmJreXFnZWMwY1RpZnkwcmZNMkhMemtFaWZvdjdURnc2?=
 =?utf-8?B?bzZqK1lxMzd6ZGUwMXRQTzM0bUVoWUtuM29iZlZ5aGtPY2dqOUNkeWJmYS9i?=
 =?utf-8?B?VnQwbVRyNURiRjhaTFBtakliQkZ0eGR6MkJBSWVYeS9tdEdzRjlwL3JDWHRu?=
 =?utf-8?B?Y3ZDbDdpb1kzVFVvcmRxT1FvMm9xcjJ1dGhwNzUxT2xKbUQzM0xRL0JNSFVH?=
 =?utf-8?B?MVc2WmRiTllCQUVLOHE0MUdUSklxa0xHc3YxTWUzQlNkNU1BWkE0bktXbExx?=
 =?utf-8?B?UExUYXV4elJiNDFhcmlKYWs1Q3kxK0hkT3hyUlo2SVZjVkVaTDRoUEo5U3Ft?=
 =?utf-8?B?WEhZbTNRSnB6dTFQb25JZFl2dUtudGRSSmIwbitYczRrNDBnZ3czZHlaOEdn?=
 =?utf-8?B?dFpCOGp1V1FLNEU5WWU1Z2FUazZHbjdSK0pYUkovN3dNcCtnOUppZnp4akl2?=
 =?utf-8?B?elcrWGFPblRQb3pUQVdwTUt4MVZkQ3NGcVBpYUUzSXUzSTBXMjhmTTFYTThE?=
 =?utf-8?B?OVA2QkhMUVN6S3MzU1lPNTIzbnpSS0MxaGwraXRNWEVNMUo4U0pHeFNMV2hp?=
 =?utf-8?B?R1kvcGdXcS96Sm5EYjM0NUEremdDSHNOcjI3WXFVUVJ3NVh2NjJsMlhHMEU4?=
 =?utf-8?B?Ukg3emQwdGJCaXhIYWhJemdpZm1kNmdadHNkZXFlR2JMOEJIaUtIcXRYdHI3?=
 =?utf-8?B?UHV5WjBlcW8yczdmWHZ4dHNEUHovVS9oWXNleU9vVFlhOXJ0amhWRDF0YVpU?=
 =?utf-8?B?WWhXa3paSU4vUUpUOHpJc3lWUkxjK1lqYmZmYzFxZDlPUjBWbFhsa0FXVU9I?=
 =?utf-8?B?YlpFUnl3Q2tlQlJUWjdnYkVuYkVTOE1KcEJPNlQxRWVEdm0veGt3c0dDSHpG?=
 =?utf-8?B?RUY1bjcyOVUyWEpNcU1PaEZvME9GRmRlei8vc3FFaVpJSS84Smd6NVpiaHFW?=
 =?utf-8?B?WXNkYy9KNlY3MGFvcWZOaExGbklLTHB2LzFEbElGSE8wM1lqQ3JaMlNhbmpK?=
 =?utf-8?B?YnoyNFgwN2ptcUhZekpNTjlaQWFucHltMmN6b0c2czJ0Q2hYaUVrZVNqeGZo?=
 =?utf-8?B?QnhUWXFGMTVrOHlDQkhTQldyek5NOFN0ak4wdXdHV0NaaXF6UzBlR21PbThK?=
 =?utf-8?B?Uk92elVhdHFhT0RDalZRMXp5THEyb0trSENta21LMEQ3aXJhSGdBbzVFR0ZM?=
 =?utf-8?B?Vkh5L0hEWFBTbEZjQ0FQLzREbHQxazJqY2w3MWZpSGdLQTA4cEV0dTUwWWdi?=
 =?utf-8?B?NHZJa3B4aVVsTVUvbm9RT29LMGsxa3BTZEU4MmhEb3VFNmNNazd5WFUrMEZk?=
 =?utf-8?B?WlJBUzAvNTFxbzN0aEtTV0lweDBRMlZGNUhZS2t5cjdVaEtzbmQzcEdITi83?=
 =?utf-8?B?Mkk2QWtCOTdUQ25NQmROcE05WmdRb25aL2prekp0MHZaS3ZBeFZsdmYzYllr?=
 =?utf-8?B?QTZmZlBHRmNwaGRYa0ZoNXNUU0tSTlV6akV4akQvdjZFdXJFd3I2cUxOMWNk?=
 =?utf-8?B?T2lhS3FvOElBOU5MM0V5QmxaT2xHamJKUGphZklNQS9vdkordEs2cEVSNWtE?=
 =?utf-8?B?WW5DVEZpQmRyRWtGKzRPSUxIOVJiV2RIZDZqTDc2dTAwR3BYK254QTM4N0Uz?=
 =?utf-8?B?eHRnVUxFNjlZR251dHdoTXdVc3RiUDBaSGp5TWNyTTI0NlJhTCs5bWN0bVpl?=
 =?utf-8?B?SEVQODVVcitvRGd6ZVdEUEUzRitoeFNBUER5NlhrT3Q1TGVqaWdrWGZMemxp?=
 =?utf-8?Q?//iNRSUZBia/bGZey1mEnDmoM24vJDnllZpr8mauflTnN?=
X-MS-Exchange-AntiSpam-MessageData-1: 9yjySR79bvHvSw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b04ed2fe-356c-4a49-b481-08df64ee69b7
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:25:24.9375
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: glqMotclCwRdsUH0k/Hy57hxmVHe1IiqL5bVCjbzNYVSwjVK5XFzKQz4HiKeLy1dllUOyQPMgwPsT+/nPeyL7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7085

Some commands may or may not be understood by a given chip. Add support
for the `CapsQuery` FSP command, which queries whether the FSP can
process the command given as argument.

In a delightfully meta twist, the command to query the availability of
commands is itself not available on all chips, so a HAL interface is
introduced to query its own availability (all chips after Hopper support
it).

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/fsp.rs           | 43 ++++++++++++++++++++++++++++++++++
 drivers/gpu/nova-core/fsp/hal.rs       |  7 ++++++
 drivers/gpu/nova-core/fsp/hal/gh100.rs |  4 ++++
 drivers/gpu/nova-core/mctp.rs          |  9 +++++++
 4 files changed, 63 insertions(+)

diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
index ecc45cffb3de..9ad35e3b614c 100644
--- a/drivers/gpu/nova-core/fsp.rs
+++ b/drivers/gpu/nova-core/fsp.rs
@@ -323,6 +323,28 @@ impl MessageToFsp for FspPrcMessage {
     const NVDM_TYPE: NvdmType = NvdmType::Prc;
 }
 
+/// FSP capability query message.
+#[repr(C, packed)]
+#[derive(Clone, Copy, IntoBytes, Immutable)]
+struct FspCapsQueryMessage {
+    header: FspMessageHeader,
+    command: u8,
+}
+
+impl FspCapsQueryMessage {
+    /// Constructs a capability query message for `command`.
+    fn new(command: NvdmType) -> Self {
+        Self {
+            header: FspMessageHeader::new(Self::NVDM_TYPE),
+            command: command.into(),
+        }
+    }
+}
+
+impl MessageToFsp for FspCapsQueryMessage {
+    const NVDM_TYPE: NvdmType = NvdmType::CapsQuery;
+}
+
 /// Bundled arguments for FMC boot via FSP Chain of Trust.
 pub(crate) struct FmcBootArgs<'a> {
     chipset: Chipset,
@@ -506,6 +528,27 @@ fn send_sync_fsp<M>(&mut self, dev: &device::Device, msg: &M) -> Result<KVec<u8>
         })
     }
 
+    /// Queries whether FSP supports `command` via `NVDM_TYPE_CAPS_QUERY`.
+    #[expect(unused)]
+    fn query_cap(&mut self, dev: &device::Device, command: NvdmType) -> Result<bool> {
+        if !self.hal.supports_caps_query() {
+            return Ok(false);
+        }
+
+        match self.send_sync_fsp_status(dev, &FspCapsQueryMessage::new(command))? {
+            Ok(_) => Ok(true),
+            Err(status) => {
+                dev_dbg!(
+                    dev,
+                    "FSP capability query for {:?} rejected: {:#x}\n",
+                    command,
+                    status
+                );
+                Ok(false)
+            }
+        }
+    }
+
     /// Reads the active vGPU mode from FSP using the PRC protocol.
     ///
     /// Queries FSP's Management Partition for the active vGPU mode knob value.
diff --git a/drivers/gpu/nova-core/fsp/hal.rs b/drivers/gpu/nova-core/fsp/hal.rs
index f2de7cc296ce..6c1bc139fc7a 100644
--- a/drivers/gpu/nova-core/fsp/hal.rs
+++ b/drivers/gpu/nova-core/fsp/hal.rs
@@ -24,6 +24,13 @@ pub(super) trait FspHal: Sync {
     /// Returns the size reserved at the end of the framebuffer, in bytes.
     fn fb_end_reserved_size(&self) -> u64;
 
+    /// Returns whether FSP supports the `NVDM_TYPE_CAPS_QUERY` command.
+    ///
+    /// All chips post-Hopper support this.
+    fn supports_caps_query(&self) -> bool {
+        true
+    }
+
     /// Return if the bug 3957833 is affected
     fn is_bug_3957833_affected(&self, _bar: Bar0<'_>) -> bool {
         false
diff --git a/drivers/gpu/nova-core/fsp/hal/gh100.rs b/drivers/gpu/nova-core/fsp/hal/gh100.rs
index 7f6c8e404f30..bf69ce6eda76 100644
--- a/drivers/gpu/nova-core/fsp/hal/gh100.rs
+++ b/drivers/gpu/nova-core/fsp/hal/gh100.rs
@@ -35,6 +35,10 @@ fn fb_end_reserved_size(&self) -> u64 {
         u64::SZ_2M
     }
 
+    fn supports_caps_query(&self) -> bool {
+        false
+    }
+
     fn is_bug_3957833_affected(&self, bar: Bar0<'_>) -> bool {
         bar.read(NV_GFW_FSP_UCODE_VERSION).is_bug_3957833_affected()
     }
diff --git a/drivers/gpu/nova-core/mctp.rs b/drivers/gpu/nova-core/mctp.rs
index 559be30ddd3c..6368ad0d8d1e 100644
--- a/drivers/gpu/nova-core/mctp.rs
+++ b/drivers/gpu/nova-core/mctp.rs
@@ -9,6 +9,7 @@
 
 use kernel::{
     bitfield,
+    num::Bounded,
     pci::Vendor,
     prelude::*, //
 };
@@ -30,6 +31,8 @@ pub(crate) enum NvdmType with TryFrom<Bounded<u32, 8>> {
         Cot = 0x14,
         /// FSP command response.
         FspResponse = 0x15,
+        /// Query FSP support for an NVDM command.
+        CapsQuery = 0x16,
         /// RPC message to or from GSP-RM.
         RmRpc = 0x25,
         /// GMC (GPU Management Controller) API message to or from GSP-RM.
@@ -37,6 +40,12 @@ pub(crate) enum NvdmType with TryFrom<Bounded<u32, 8>> {
     }
 }
 
+impl From<NvdmType> for u8 {
+    fn from(value: NvdmType) -> Self {
+        Bounded::from(value).cast::<u8>().get()
+    }
+}
+
 bitfield! {
     /// MCTP transport header for NVIDIA firmware messages.
     #[derive(FromBytes, IntoBytes, Immutable, KnownLayout)]

-- 
2.56.1

