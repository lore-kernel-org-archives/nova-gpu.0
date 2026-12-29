Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798588406;
	b=bhGI/VXgJJisWMUpDN8aBVmoPoRuyfd5DJVN/z3DSDvKW8ygHk580Hq/vMWnuwB7Gipu
	 I035oV0P1nAoTUQ0edFHKH3VHD1KH2gAiZxxIGVsegmBs9p3DUAiNbFpVMjTQV0MjUU5X
	 bxlA+o/ijZpASh9oHYOFPa36bpbwO5vABu5mVcOOQbAS7P6nbMRTNjAghSxutW4D7ID4U
	 mC7FP/Hqlwac/5fDzhvhviM6LcVmw3MnY5ATGk1IlRhHugZRpQrd9INM2Ka9A3SatRCpX
	 Z5VHFFBlJLpW+gKzwsCSFVVnqHJqYskTtegJWj4BBkcbX+E7am634LIu4TfJj53MM8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588406;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=WIFiQuCZVVM0MHhfY9+l1rpobKOFQIkSs6VEAr4ZjqM=;
	b=ivw91pH55AAr5Qye6gz25MUmHOqNy2i7N8PDlfIFHipgpD1IGNTzt24rBa1ZdR703jlA
	 BvPSC1cQd+J6NQ/MHhu8oBJxS5tGlVlt4JmVI46Wm2S3XupJdTtBpCX6frEdaj+Fr2Sl+
	 9CC8i13JA/5+f8+IieKV7PBNgFrCsXSXLsyZumeh6PL53Mv93Q7//WebsTuUAjW6myRuF
	 meGh+A3UIAhtJW18+9QRa5g1F3oEiMugKqlSWOmzBXerO61HhZBEgIgT9JFmyTPV01a5b
	 IwUIjv7rn1sZ81pN9x1VmBUXsyyn4co78v1V30/uNynZxGcEvcn0/YTnmidKrNZsdRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uoQB4AEI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.56
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012056.outbound.protection.outlook.com [52.101.48.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C41606A335
	for <nova-gpu@lists.linux.dev>; Tue, 29 Dec 2026 23:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C41606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uoQB4AEI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vETXYqNLQTdtKYl2FmDbdityZK3ZMICcPYigDie0UpOKhDI/rHFCOUM8s9yuBYbvataoTbZg3zA2tu1cmaTqgjI+B2N53aWAC+Knn6xZr7SdU2Y86ojVIpNKHbMKij55FfJs/jfh/Vlq0hJkFRYVIeCEcajOTPPP1IKGYNI4exit/xopnrVl/MG9V9Z0BrpUUhjmyB+rMqRFp7ol3QOl07pdoOn5C9JYsHQHI/FMZ6i/HgRIjGUysPxAUQBcddrCJsb/CXN4LiS0AtAf/bpIFIKznEWKgmVWMlsQIUl/Ngm3l2+OzsGF8IhA61Ul+oiOB24wZe/YTm4fwwMoxPjNTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WIFiQuCZVVM0MHhfY9+l1rpobKOFQIkSs6VEAr4ZjqM=;
 b=CYoeqW09KNQU5a/kIl38/kZ9DFOCVDAVeK5a+/DJEGjEI13OQamfzzMWY1dJ9gwOE1ezyLKA5KCO3Fsb4vML6SFFU4JJSK29ZxC5jvTTIxqsgXKqfUiyIUCPprG6573QJIHXlx63E16s6DO98kMsO2RMVJm/T+snBKmNAs0ZA7bYcESszWqjK1MKiGlntluMcdZc/RwQCLt1ANjXF98tdqeHXtldw6hkpbc/ZG0hQ9y9sSQGYLzA5CmgawBDRt1fP8jJRmxWTroyKYj+kvQFOgyLQq7X6IB1kv5BNIg9BBXNAcLfMX8YDlOtwcsFik2BqySyPeGcfTc0vhQ5iF78yA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WIFiQuCZVVM0MHhfY9+l1rpobKOFQIkSs6VEAr4ZjqM=;
 b=uoQB4AEIApcJtFwJdCIfsJLXpoxyaXXaqB6Wkz3zPNfrilTY6ZWpM6hVV7HOAC3RCG8KkJDRDaCTlhJd7hsUMqqCOmGhbRM73kZJbmjd1JPwUgVEgh+FyZpQliPgYvaly1fpKOuRx3GL7id0rGmHV5OZTZpkmNfHwZbuIRGY5bMgHF73JMqGLMKyqYz/Bx9DDFdL6xv/VQzEZE9n1rSkj/UHy3t+Ljev487Z+/vVHB5rhupgyDpQKLzyOMBhL6LiPhmC9dXwYH4OkP4sGxPoiwcmmD9coLbGWDMGyTzmGn0SONlwJlLbkxt7fNZf+cphq+nPa5G18lL8rgbhYN/wqg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by DS2PR12MB9567.namprd12.prod.outlook.com (2603:10b6:8:27c::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 23:53:19 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0779.007; Tue, 29 Dec 2026
 23:53:19 +0000
Message-ID: <f7d72dfb-2f86-478e-9a34-b3c6c9c1a254@nvidia.com>
Date: Tue, 29 Dec 2026 15:53:17 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gpu: nova-core: wait for FSP to become idle before
 sending a command
To: Zhi Wang <zhiw@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com
Cc: airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org,
 alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, tmgross@umich.edu, ecourtney@nvidia.com,
 apopple@nvidia.com, nova-gpu@lists.linux.dev, linux-kernel@vger.kernel.org,
 zhiwang@kernel.org
References: <20261229090952.3742729-1-zhiw@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261229090952.3742729-1-zhiw@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0014.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::19) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|DS2PR12MB9567:EE_
X-MS-Office365-Filtering-Correlation-Id: bac44070-6e4d-4a1e-608b-08df6606ea08
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|261223233116899003|23010399003|1800799024|366016|5023799004|11063799006|56012099006|22082099003|18002099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021135927099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PjSUyr7dhMaxvKtKQ6Hpf46tXdyQLBVd5rlpXYA2bVUuXs1BOrVt7rUt+m5nfbAP6I7fETo/EUoGCe4C6je0hgAMpyRebifOVY2gD/wlFpb3Zcj9gw7g8A4FEIFdWfU6qcENXuUlxyHJStTeLKBmylP65EsrpzM5XE+EHfjLnIVIkQXAyOicjxiyI/g/XWTBNAC0TjsIPau8y6HNe40gaYKNXQ51Ax5+yQG3SRanNkc0ubMe+/1znw/Pa1d17mEdsmFfW3g2tHJDInZvePQrsRjpKYd1oRKeDDwgckuB1R0zfMYKt7p6hAjxyXqxngsM6KBkRxNOTxPg4GVXB9fw+sTUvX/psBogzu4Eqlbpl6tq9KeHDwBUdi9Tlh+3S3EgbOEAN6DpD0IgLDUKVwAlRR3EyZIqpWppHXNN8PFNvKAVhfTKAoWK5huze8zsnckMNzCNiRToOyJCeTgf+W+BZdUShfN7XWrrlVwIDiKWwilyd0dVl7FTVNtfEk3KXH5qPvvPyBuqXb0e93uAFuRmc/xt1F2J1tzqWgg/PvmK3tSVoPweQWCbq+pm2hUOxYi50LG9aXtumUqzj0oohqkxXJkFZnjJGoa85s9kene/MkPsE1PB66zoJ13Dcs6jSO4tLVfS9HomyIe03RgItDBzZkd4uJs2RZGPjGHbR1ruLWU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB5614.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(261223233116899003)(23010399003)(1800799024)(366016)(5023799004)(11063799006)(56012099006)(22082099003)(18002099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021135927099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bkxPUHZqRGw4aHM0MVYxNThVejBhWGlEV25YbTA5WGxDR1hqU2VLSC9pQVA0?=
 =?utf-8?B?TllGeHhmcVpHSTIwTGZ6K1lLc0NpSmVuQ2d4dENERGpaNHlydWhXZk9DOGJT?=
 =?utf-8?B?RUc2ajh1aTVnRUdmczBxSTgrbjZZS0hvM1NuLzFGS25hUDVKRG1RWlNoZCt3?=
 =?utf-8?B?bFJxcUJUQjROR3MwbmxwdG5FN24xNFBiQkJIanZvakF1cUdrWUFack5BamJR?=
 =?utf-8?B?d2tVM1RsaWU3Sm9kM242Z1N4em04K2ZtS3kxQjRZVDZaNzJMYTlreXp4eGVK?=
 =?utf-8?B?RUNHTkQvT0lSN3NkWEtkZGhNYzhPUXJDNHV4WHR2cFpMS0RMSWM5VzI3ekw4?=
 =?utf-8?B?UUhON0t3S0lPUHJtd0VoVURyMUVtTStBK0JTbm1RT1RSVzRYME1VS3VLSDl2?=
 =?utf-8?B?SG9pVWtsQ1JyV1R3S2JkTE0vYUI2S2dWQjdmR1k5NGZ2S3pVNVZJY09jUzNs?=
 =?utf-8?B?K09EYlVRSk1nTWhEUmlucEsvUWlRNGYwRllpUXVXMS9BY0szVTVYVS81am1S?=
 =?utf-8?B?bVZ2aVpYYTlwRWpVZmhhQm9lUVhqZ2htd2QvWjZKd1hKTXdQbU5janA4b1ht?=
 =?utf-8?B?c1V1QURFN2ZST05KTzIwMXAyWW1TdnozUUxQZVNydEhtaVBidkVoTkhKTVJE?=
 =?utf-8?B?N0JTbkllcVZpalhjdlhaeGM3b2JsQU5iQnVXWm5Ja1ZZTEt0K241U2txQU5n?=
 =?utf-8?B?d0NYb1ZXMkx5QjgxZFgwaFdnZnZUZkQzTThJRVFHNUwxaHFRSEFzUmcyZ1Zo?=
 =?utf-8?B?KzlVZUJFUExCdDE2R3YxK0NNaWFuS1VRS1RVdFhZZjkzdEFrTTBjbmJrK0Ro?=
 =?utf-8?B?eHc5NHJ4bXJvU0lacXdteFA3R1RLMVQ1akdZSDR3QlNDb1hGOXU2bXFhNGtC?=
 =?utf-8?B?ZE5YcnRQeFpGNmZTYUxsSGlFeFdFaEN3WlRMaVZIT1FJZDlQajR3YU5IbHA2?=
 =?utf-8?B?MDJHcGRSU3JuRitZS0hEdElTL0JqSVV6Ykh2NGxsN1haWFF6WUowUzFQRFlr?=
 =?utf-8?B?NFlqbFlmNkVUcTFpSWkzODJXWkNlNTNPZFdwQ2J0Z200UHNiaklQb25oaVpX?=
 =?utf-8?B?dnYweUdrTy9tbVprRy8xTjdIR1BTTVo1YTF1eVZabG9VbVhaN2hBcjZ6aFJS?=
 =?utf-8?B?dmlnN0ZFV2FHNGJnZUNPL0JCNEFpcmlKMnNhU04rT3pOVWlLUlA4NmNraDF2?=
 =?utf-8?B?ZG5VK3Fnd3RzSWpwUktuWVpWRkJhaVNEa0g2eHVRMS9DMTdpaitSVVVhY1RM?=
 =?utf-8?B?WFgxVDg3MXB5U0UyNUR2L0ZZa21PTjI1UXArZFF0dGdpdW9rQmtvQ3JpYWpq?=
 =?utf-8?B?b0tTL0NuZmJRYTdaVTVkVS9HdEdHd1NIWnNpTGdDcTE0ZUt2K2hqMHM0QUNS?=
 =?utf-8?B?R1k4dVAzckZXeUdSTThKWmpHWS9ncUdTOFB3eG03U1hDeXZBVi9aaGtOaDBO?=
 =?utf-8?B?SVdPQUJ0SmJibjNsUVdTTFU1Y1o5V0VkQWVuUFBhakhtMGtTLy9CTmpYOEJU?=
 =?utf-8?B?TVNuNTJabzlPNUVrcWp4cUQ1WEpEZkV4UXR4VC85d3lLMDlmYnhaeitXdnNB?=
 =?utf-8?B?SjNOZUYyUnV6QjcraGFYVzFONkg2b2hGN3hXVjI5NFl0QmZlOE5zV1pud09R?=
 =?utf-8?B?alFteEcvb1RhTzZsOUtudlpvdkV4ckxDbWt4cVZGQkxSbTRoczJGMW0ySmZC?=
 =?utf-8?B?QTkzcjh5elk2UEF1bUcyTnREbnlibWxtcHVkbUx0NzQ0ck1zVHNycXRVYisv?=
 =?utf-8?B?RkhseGJHTVFDRU5Oc2VzUkFwdTVwWHZDSTR4WFFONmxEb2JhelpsYndPeElL?=
 =?utf-8?B?MlZSMDJpL2NxdXJkQ3kzNGhlb3Q3UnpEWW84cFlvYjh2ZktUdTRqNFBmeFh4?=
 =?utf-8?B?ZDJpN2lhL0YwTi9WbHBHYS9EZ3dpc0NWTVFHbTZYd2dXS0ZVeWVJR3lPUjRD?=
 =?utf-8?B?L09kWEM5a3l6T25RR3NRRTBmbng0c2hsRXpCNUw1WHhTeUJZSDd0cVBwMFBD?=
 =?utf-8?B?OFlqZnVOWTZZck1sdDNZUnRBL2p2bXBSMENpdkR4ZlZuRThkckNEbU5qSEps?=
 =?utf-8?B?c0IvOGRKUW1oR1Y0TTFseEc2RHVHWUJxT2pkOEZhRThCaVBTcWJsNE5Gdisx?=
 =?utf-8?B?b0VPWTU4SWI1WXY2TXBnb3FaVGFMeXptZmJjT2hrT2JlVXNVbzFoMC9sSEtV?=
 =?utf-8?B?ZUk0SWp0dktpSE4rWmF1Rll5ZlNyUThvcnBZYzk1OXJ2andZakIvQTkxL3pS?=
 =?utf-8?B?bEdCeFJaVC9NTzdqVmU4TmYvZXdQR3BEczN6VDkxd21wVGYzYk84WFYrZ3pH?=
 =?utf-8?B?VFNNTit6cnhRckpCb3ZKL1cvaUpFcUZvbWRielRMMTl4MXJNMlFhZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bac44070-6e4d-4a1e-608b-08df6606ea08
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 23:53:19.6662
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H/1QOSORZb9xi3NtHYHR/OsSvLlIH/SRiWPZZ6/NR8Zqa48zdJ10b/vUfhVQDc6IPjhWT8ClARjtvFY6rWy85Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9567

On 12/29/26 1:09 AM, Zhi Wang wrote:
> FSP may still be busy after the driver has consumed the response to the
> previous command. In this case, the message queue is empty while the
> command queue still has HEAD != TAIL.
> 
> Writing the next command to the shared EMEM at this point can race with FSP
> finishing the previous command. On my GB202, this always causes PRC command
> (ReadVgpuMode) after CapsQuery to fail with error 0x202.


Hi Zhi,

This sounds reasonable, although it would be a nice touch if you could
more precisely explain the steps that reproduce this failure: who does
what, in what order, in order to get into this state? I can't quite make
it out from the above.

Basically, nova-core writes each FSP command without checking that the FSP
is done with the previous command?

> 
> Wait for both the queues to become empty before writing the next command to
> EMEM, as OpenRM does.
> 
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> ---
>  drivers/gpu/nova-core/falcon/fsp.rs | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/gpu/nova-core/falcon/fsp.rs b/drivers/gpu/nova-core/falcon/fsp.rs
> index 8e1236ae83e8..058657eaa4d8 100644
> --- a/drivers/gpu/nova-core/falcon/fsp.rs
> +++ b/drivers/gpu/nova-core/falcon/fsp.rs
> @@ -140,6 +140,15 @@ fn poll_msgq(&self) -> Result<u32> {
>          }
>      }
>  
> +    fn is_idle(&self) -> bool {
> +        let cmd_head = self.bar.read(regs::NV_PFSP_QUEUE_HEAD::at(0)).address();
> +        let cmd_tail = self.bar.read(regs::NV_PFSP_QUEUE_TAIL::at(0)).address();
> +        let msg_head = self.bar.read(regs::NV_PFSP_MSGQ_HEAD::at(0)).val();
> +        let msg_tail = self.bar.read(regs::NV_PFSP_MSGQ_TAIL::at(0)).val();
> +
> +        cmd_head == cmd_tail && msg_head == msg_tail
> +    }
> +
>      /// Writes `packet` to FSP EMEM and updates the queue pointers to notify FSP.
>      ///
>      /// Trailing bytes shorter than a 32-bit word are zero-padded in EMEM.


Let's update that comment documentation to reflect that this can now fail
with a timeout. I suggest this:

diff --git a/drivers/gpu/nova-core/falcon/fsp.rs b/drivers/gpu/nova-core/falcon/fsp.rs
index 058657eaa4d8..fd4485ff32e1 100644
--- a/drivers/gpu/nova-core/falcon/fsp.rs
+++ b/drivers/gpu/nova-core/falcon/fsp.rs
@@ -151,9 +151,11 @@ fn is_idle(&self) -> bool {
 
     /// Writes `packet` to FSP EMEM and updates the queue pointers to notify FSP.
     ///
-    /// Trailing bytes shorter than a 32-bit word are zero-padded in EMEM.
+    /// Waits for the command and message queues to become empty before writing `packet`. Trailing
+    /// bytes shorter than a 32-bit word are zero-padded in EMEM.
     ///
-    /// Returns `EINVAL` if `packet` is empty or too large to address in the queue.
+    /// Returns `EINVAL` if `packet` is empty or too large to address in the queue, or `ETIMEDOUT`
+    /// if the queues do not become empty before the timeout.
     pub(crate) fn send_msg(&mut self, packet: &[u8]) -> Result {
         if packet.is_empty() {
             return Err(EINVAL);


> @@ -154,6 +163,13 @@ pub(crate) fn send_msg(&mut self, packet: &[u8]) -> Result {
>          // Update queue pointers. TAIL points at the last DWORD written.
>          let tail_offset = u32::try_from(padded_len - 4).map_err(|_| EINVAL)?;
>  
> +        read_poll_timeout(
> +            || Ok(self.is_idle()),
> +            |&idle| idle,
> +            Delta::from_micros(100),
> +            Delta::from_millis(FSP_MSG_TIMEOUT_MS),
> +        )?;


Now that send_msg() can timeout, let's add a log message to the caller,
so that we have some hint about what failed:

diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
index d4232b695455..48263a36f1ab 100644
--- a/drivers/gpu/nova-core/fsp.rs
+++ b/drivers/gpu/nova-core/fsp.rs
@@ -504,7 +504,9 @@ fn send_sync_fsp_status<M>(
     where
         M: MessageToFsp,
     {
-        self.falcon.send_msg(msg.as_bytes())?;
+        self.falcon.send_msg(msg.as_bytes()).inspect_err(|e| {
+            dev_err!(dev, "FSP send error: {:?}\n", e);
+        })?;
 
         let response_buf = self.falcon.recv_msg().inspect_err(|e| {
             dev_err!(dev, "FSP response error: {:?}\n", e);


> +
>          self.write_emem(packet);
>  
>          self.bar.write(


Admin note, perhaps more for Alex:

This applies only on top of the clock boost series, because patch 2/5
there changes the same lines. The missing wait is older than that
series, so this fix could go in first, based on drm-rust-next, with:

Fixes: ab42c32347ef ("gpu: nova-core: Hopper/Blackwell: add FSP message infrastructure")

thanks,
-- 
John Hubbard

