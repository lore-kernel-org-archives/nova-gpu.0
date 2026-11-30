Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796028198;
	b=Wd9nzRWyV9keA50PLsMG6GCIzhay893es9yWSBO7BlLkG/dwVTBUbgxyr6V4TvAv7V5w
	 L0KXKg3G2JZy21yoSbfPhrf48fwtTjosb6iV38JiYlJREvlS0IOuWGF9f/16DksD3jThU
	 EIBMAvKbvEN0m+xiX4JcfeNjwWmCqxn8HZULdsBed3tbk1B5csq5et339YCTo1fXPunFQ
	 aN7NuVK3YnWO3JxGBvG7BuHMEJcta3k1wluZvq+xhtqhqPe3GU1NAcG8qyG0n38kLEmzF
	 4sCjtVe4RWPWkdtL+9jINAJZ3iNKNFDUSRxy8gxv6S1ZQIzSEtqC3WSuawo4oH1SBag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028198;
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
	bh=4ek8DsxUo4KiAnaW4SrR/yaiZFHmwS9cfUOk6gVPbVY=;
	b=TSbUqThr9iYXCGnHu4utXH9I1y7rFrCxT2NrK4usSVVjTRvwlJ2elVN2jLXqM5C9NPNT
	 rpEvMBMkOVtKuO7kQw+BeP5HB9Npf4DX53fv/3aRszZqX6VTpusQz6gRx2xdXL3IahVL2
	 L+h/BhrabeR9Gc6I5MyqoU088KfRnEZLahQgh2WQjunhPWpPgzgfrykBD2SCIC7Bu9SV8
	 3rRwECFUd2H827aDNswIsEnLvPBZEoJjRzd6QtBqNkvgk1Xxe1Fnm1cyzCVVOLFskIzgM
	 Bl+/TGZSyCdz2QeqaRQ4IyY9+4f16If0cTOnul1cAlDjXBGlnu+HWNoVibhBi2LycmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JUvItf5d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.8
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010008.outbound.protection.outlook.com [40.93.198.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418D4606A32D
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 08:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 418D4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JUvItf5d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NvVu7IYQKZincdUG+1AYC7Oj+UNCiyyIzLE+/l+g48ENi+nXcA8UZHO67LrNhIfplDHL7QNktKZD6CJ4ejynhd8vTNRg3bME6s2+4qNsROz4/QfcvFwyF74SmBuzdP2aiCVgH4x3ZpNPKeZefeAch6te845QxSxjRxKFvU0J3M8B3UhqK1lCsXQZMC0QvfqyeWk6FeVo97/u8cyvEk1fnT+l0C9IBYVWjxO43R2asbcHTqXKesm7sYBoh8hOXQDeNlFbBfnt2d2m4x5dIHI2I5XWzEsmZwKOn64gLVyU4SN0Nl6HmZyq9EjvM0S+IEJYuLzGI6JG/PeTgIXs12+U1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4ek8DsxUo4KiAnaW4SrR/yaiZFHmwS9cfUOk6gVPbVY=;
 b=ljEsOPOZWcQjC7WcVwySHoq/lgRVWxnQ0QhyeWhSKYzXY8kGcMBgoRkGrwPu+2hnEGoCz57RuRBPb51CKkglS99i4p8TRGHDH1PnqA4BY2XMwv8NHRdpq40xlym7SZIepx72orEwTOi+Io9eARdCIStFPsKozyA2jBTngpfLrSlt2sp7HmF8z5v0UbqW/OlRM63wPih1V1toIwik4qIGgQyCdIreqoTYIPdqjhytK7YL+Z8mamNr2+defacEOOYKCW/p1GOJ6hMJjhPfovvts5hiugge6LdFjAQnnF7SlYn66HeSLVrUSYqmL3YrIL4Lq3dwVqRKxVZGJS4iEeStTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4ek8DsxUo4KiAnaW4SrR/yaiZFHmwS9cfUOk6gVPbVY=;
 b=JUvItf5dxg5XB6+kfXchf8ftYrQbnUmc+r5SnNIl3a8/Ftjt8hNXRklumjz/7yl9r39la5JDC3OQxHIfOuiueGx6Ab4NFrgBG3xtN1ZP/VqpdSffXDtmFqGxJh9D4GSoqzSryRsTgAVAtjhnCAszzENr7KESxVgcvjncavFVIB4L6OASlNZf3MeuFTn4SimGDQRSZzQKTyc0kh0CoDwCcelJd8kCBO3x62fDqYg9j+qYw57vN9PtibWUzSy+3lwkru6brmg5pyd7k8Vdqi4E3aotw0T/Hwb+53BcPEL7sMSHVGpk0akKb9zaqXKm6Mr4gFS92Fa4kaKbESXmkiWPDw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS7PPF5A996E821.namprd12.prod.outlook.com (2603:10b6:f:fc02::946) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:42:59 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 08:42:59 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 17:42:35 +0900
Subject: [PATCH v3 09/11] gpu: nova-core: gsp: compute the msgq entry
 offset in MsgqTxHeader::new()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v3-9-55aceca8e958@nvidia.com>
References: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P301CA0117.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37e::8) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS7PPF5A996E821:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c8b971b-2126-4036-26bc-08df4ebdf042
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	i8Pnfm1WY600aKmB/zJ8bk5xgx6DSVduVESS9xJYihIUd4O2iMlOud8znrr4m32z+0+96rAMvxnA8gKK7ZONkHAvEdxvWqefoy2GYdNnaPnq+yNs77REUtQ88r/o0eLEZZieEmJ6HJroyWmci8zx7EJ/9hoUv7PJ9JE+VPXkbgIpZA00xXH+/uo7qow5M60jrqnU90FkZOJf7HYaUY/Xfw2JCo4LsKtx1EwQIIkVTx/Uf9a4o3aIzhYE2GTMkVwhq45bpC2sg37pB1kAoSknhSqFUt1Og3UTq0dd/aON4pr/9DLebhnLtf0Xra52nKU1B3KdOaK+LNSMBni/x+L363CUU4SJvBDLcZgbdy9Sj14SBEMDzhp41JSSjS9A84go6iSwM30ZDf3T41jdHsEoY8EJd6n0IAM2AaWIOhkzCSGZsxUMMb+MzMiK8rrnCcr4oIwOE210f3qDYyO9F/VjsKNMPDCfKnLVwAiemLnW9dC1RzhhjkmAg2zHktxLuRfoh8J5ALfg5lux3Jn1yxzyKMNn9EIwP4zheW70i53kV/DNsOtR7D3BpjDdGoibkksHIej5TG6UiLRMEaG1yIdVfUksnHSK1sePq/iLyHD0hVKWoXHm9O7br3l8oTbiLrT78HbP4ZZqA0wq9iqXGx5reD/+Isk7ho9NzGyiUY0k/u8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OWpML2lJa0daZUVscDgxN3gwVDFVVGJISmx3dlhWeGxERzNuTkJwdlRvNVpa?=
 =?utf-8?B?TkxwSmtyY1Q3OFpBTnM2VGd3dVJRLzQ5UUR4Wi9UeVUzdG05WHgzK0FHWnIr?=
 =?utf-8?B?Y212WXlGdThnVUFiWFpiZDVONGJSZjd3a0RvZ3BjQ2tLREFNRTE5eCtYaW84?=
 =?utf-8?B?QnlkbjhLRDB1VHh5MXRySjI5TE5mbjltaU5uYm9kTXNmNXhGeURyYUttTkR0?=
 =?utf-8?B?QXpBcGhnUTlBalEvM0hkK1lncnUzM3lMYm5uelBPZlZaT24rS1M0OVlWdTNa?=
 =?utf-8?B?RkNBQkE3bVJHMWdVdEQxQ1RYSm9mNmJYL1RUcjZaaTBQOVYxZDh6Z0xORzJs?=
 =?utf-8?B?dWNXWm54UnlibWR6Z2JkdmI1VGFERTByZTBWcFlQbFJEMFhXYzh6aXJQR255?=
 =?utf-8?B?STdiNUlnRzYxV2JoY0cwSDMvM0p4cFNNSDZSeWhuMkRjNTJTVVN4ajdCaU4r?=
 =?utf-8?B?VEJBVy9CYzZMTFNhMTlWN1JDTWU3aW1QRmEzRWRsNno5OUpkSitSZ3ViMVBO?=
 =?utf-8?B?SnM2cWpnNjNqeDZrK0g5ZEJCRW9MS0k0V0M4M0UzUThzcFN5VmZJazhWMmsx?=
 =?utf-8?B?UjI0bjhsakkvSUgvKys5NDkyRmdJRTRVNEtBWWpJeUVJcTdVQ1pML09SVG52?=
 =?utf-8?B?SitLblJBbnVIYTVqTG1oZjZQQS9pZTN6T1NKNm1CMkMwZFBIdDZnSzhjV0tN?=
 =?utf-8?B?cWMyMXpMM1ozZ01leGltVjE0eDlHVk9jT2NsTUZPYXZMRlpZekdSZUs1RVpi?=
 =?utf-8?B?QVFqbWJ4a3VjVTVocVlxN1o1anNiUGRUbE9DbHd2Vzl6M3dmR2pmeE9qZ2pR?=
 =?utf-8?B?bFFCZVVJR0w0OE5wVCt5OGdjbHhGRUFJcmovTTFrWUdhdjNyWGFROC8wU2tu?=
 =?utf-8?B?ZStzMllCWEZGQXRzem9UYTYydVY5ZWtPOWdodWl5MUZJc3NyTXBhb25RM2RC?=
 =?utf-8?B?c2lWeURKUk9XSzFCSzhWNEhuNUtFUGNNVC9hazRSb3prbEIwR3lkeE1WYUR1?=
 =?utf-8?B?NGJUanNnbUhZaS80UG5IdCtWTENXWEozSzBNc2pKcGhraUxLYUdEdWJvU0FV?=
 =?utf-8?B?Z2lmaXIxTDI0T1pjSmgxQXBKeGtGZUhXRHlmcHcrODhPdHJ6N3NUbWQwU0Fl?=
 =?utf-8?B?VitkVFN3QWZraHdKdWdHYVJQMkxwem9GckhUQUtZcWpvTktoWDlmY2JXYyty?=
 =?utf-8?B?aFRmdy8wTWRzK3RrNitlUHVrVnU0cllHS3dhd2dSTUdDbGVvcG9xckxVdGk4?=
 =?utf-8?B?bWhrR0diUlZPd3BSOHVTYzJZNzY0QzcrK1JEUDhScTB2a2J4bkxsdkcxQ1Iv?=
 =?utf-8?B?b3d3dlNHdDFtOFZNTC9jcWlOWlkzVXNIRGNGcDl0bm92ZjhkMVFyZHRQRGFl?=
 =?utf-8?B?MkQxUEJnT3VHbzJCQ0d5cVhUNkxxTEdBeUx2enhjT3R1MXF2VkxiVllkamtv?=
 =?utf-8?B?Y3dwTnlmNllmbzZDdUlGZmRDY2FQZmVva29yOG1hZUIweHdva3h5c3MvTXRj?=
 =?utf-8?B?VGc4c1lHQVhHWVBkbzZaR0srd0NWcDBoMm9qUGhtVU1nYzNuRnVaMW1KVGxO?=
 =?utf-8?B?Z2RDdjVGSzRSeUdUY3RVbjJSdHp0Q3M0NDVONTVxT1JOdUVYYktTVzdhYXBz?=
 =?utf-8?B?cmpoMEwwTVZxNHYzM0s5Vm1BR2QxbXZ1YTNFRGlVSzViUFJ2TjhCTGY4SkJC?=
 =?utf-8?B?amd1U1lBd1pzN1VPR3JpaTBXR1RPNTY5WnQzaitPK2R2QXNVQStwc3hMZE11?=
 =?utf-8?B?eVJxOUxYRW1TbTVoUURyMWZjNUhzSGFHUHd0VTRLU2lIUmFrMkowcG1YcFhT?=
 =?utf-8?B?UG1xbEVJUjlpL2RrL1YwVHZWY21UcHFoQ0FxakswUWREaW54MVdBTW9ueCsw?=
 =?utf-8?B?R1FEWUt5ZFAza0U4aGxnMWZNK2dYbG11cVZBUnFpcVNnMjR4dUE4aEZUOCtn?=
 =?utf-8?B?UUlIVUw5N3g3YTUvZnI4b3NxenFLVXY1TTJ5dTBqQ1NONWM2TncyRkNsZ1dK?=
 =?utf-8?B?SnA0MjFPenVRbjBHWmZFakQzUTc1Y3RzQ3dUeVBHcEpjZU80ekhhK2lpYTRn?=
 =?utf-8?B?K1BaV2pvMXh3MDRPeW51U09GUkNSN3AwVE9WRG8ycXAxQnEyZDhidFp3c0lV?=
 =?utf-8?B?T1pFTmVsT3d6OGVmSnUyQU1sWVBibGJrUlBWMk5QdVljbnE2U2pmVEsycExo?=
 =?utf-8?B?SDByMG1GNloya1MxRks2eWsvaGtkMzc2MWkyQjRSMmQ4WUsyb1hPeFg1Vmxo?=
 =?utf-8?B?VzQ3VnZqbnkxZXFnYi9SajR2a0twRmcvZUhtNEdrZFNtZmpwcVNhMW1TM2Ns?=
 =?utf-8?B?RzJERWdZYmpEc0NPTjNrQW01Ly8yOXlGcXFoSFlFV2F1RGd4Q25zL3BhUGZp?=
 =?utf-8?Q?2nDvC3yPjqU64SVmNqMfsvsLrtWfcCy1Q1roc4GSwiLBY?=
X-MS-Exchange-AntiSpam-MessageData-1: sET9VfECHyn/WA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c8b971b-2126-4036-26bc-08df4ebdf042
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:42:59.7603
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vkdR6EZeBTBj5LEnUPGHR8eoGjycpfUg2zNRH3sjlvFW5fjz/KeHi6+7bo1ktmWZ2Q+f30sJFgLOtzv36yC30Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PPF5A996E821

From: John Hubbard <jhubbard@nvidia.com>

The entry offset is a property of the queue layout. Take it from the
layout of `Msgq`.

No functional change as both values are `GSP_PAGE_SIZE`.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[acourbot: use associated consts instead of parameters for constant values.]
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq.rs | 6 ++++++
 drivers/gpu/nova-core/gsp/fw.rs   | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index 2cdf8c1f7189..54b5d94d1328 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -473,6 +473,12 @@ impl<'cmdq> Cmdq<'cmdq> {
     /// Offset of the data after the PTEs.
     const POST_PTE_OFFSET: usize = core::mem::offset_of!(GspMem, cpuq);
 
+    /// Size of a queue slot. An element spans one or more slots.
+    pub(super) const MSG_SIZE: usize = GSP_PAGE_SIZE;
+
+    /// Offset of the ring buffer of a queue from its TX header.
+    pub(super) const MSGQ_ENTRY_OFFSET: usize = core::mem::offset_of!(Msgq, msgq);
+
     /// Offset of command queue ring buffer.
     pub(super) const CMDQ_OFFSET: usize = core::mem::offset_of!(GspMem, cpuq)
         + core::mem::offset_of!(Msgq, msgq)
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index ee97a44a87d5..ea0bde95d659 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -715,12 +715,12 @@ pub(crate) fn new(msgq_size: u32, rx_hdr_offset: u32, msg_count: u32) -> Self {
         Self(bindings::msgqTxHeader {
             version: 0,
             size: msgq_size,
-            msgSize: cv!(GSP_PAGE_SIZE),
+            msgSize: cv!(Cmdq::MSG_SIZE),
             msgCount: msg_count,
             writePtr: 0,
             flags: 1,
             rxHdrOff: rx_hdr_offset,
-            entryOff: cv!(GSP_PAGE_SIZE),
+            entryOff: cv!(Cmdq::MSGQ_ENTRY_OFFSET),
         })
     }
 

-- 
2.56.1

