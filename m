Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798835927;
	b=Ud42rdDMOgGp0yAoA3tRuJFS04zVmWM9XqwJBZM7unau1Q6QjKAVmMHnlRH9s0FH7DML
	 B/p2ajIjnwvu1juBhOkPLgm2D+tnopFpttYqPiO5a3+DOMID0b5wI8acMUKRJY3hz/ihM
	 9IRPrlr7aVEL15i2NWz22waYlqgIollpcvqJiSVLWwLyJQFrKMdrZrDP/wTZDcvQBAH9W
	 NPafBRvkxTJ5fwaiS52fo0QRTn6JR7UR+iIsmE8yjgZQs0mQ5yzqTtDQH0E/MAUjmQ7yB
	 bCMymci0NgQe0cA4ZlWPgbc6usvwqzjcFkrYQHaBDleOtHLwSqNKq4X6M9UhoClrA0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835927;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:In-Reply-To:
	 References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=vdOIPlUIB+eG6GJr13zgd4sfJLu931GxmoBCDsQ6vPY=;
	b=E0Mcvl8ktxUv8V7zRSuGJFiG0nhBj5spXQgz+YqGCMlLSfnWl73vvK1XGWrTewJBhttm
	 mT8FWXXjhjKTusr4gcownAufRKVBzVqkmdbmHv3sUBEzaiRrNMU68u4tSgAvnH8CG4s0S
	 hKHBj+P0+9HnxTudoRQMsk16QT1MP52nmRs+d7/6f4KPaepDidkcFBkzRSADJw71+kJoP
	 nnWAirCV/NeQS7Mv5BtucJwLV8ao244zeZx2BEb4b6m1eS2JiRbg3snzljIPWroN2vrjR
	 cdTuUndKmViL511p1Q/kFc73tywStxireZkarswAlfjNF8onEV37GvqC03CZZh/ZNNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SZI2GjG5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.27
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011027.outbound.protection.outlook.com [52.101.62.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D715606A685
	for <nova-gpu@lists.linux.dev>; Fri,  1 Jan 2027 20:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D715606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SZI2GjG5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aisZo/dClcW21UW8aKe8chaDiTwv8P5WMnreriM1GYp2ls8d/BuMINY7ZDpJ/tJObWalwMHvpoKQZnvf7Hwc1Td7iqHm+VZC9LTFP8YVj6XSskISnFVaX7Isjr9gtYVaEEnfFqUrT2LaaJbTFx7skGY3BN31nCe7Vuss72O3VO6QXE3KnzqGaUBcusPwkM52OWevWF4IUaZqowwT2EQ7g/XDfEBlDTvKG1nDW1ewjWkOWE7a/RremqJnPGMzBQ4V14UGoUkzfNtKslk5jKR5StGiY6IyXBQmbGb+DNqwRPXflcHcXoKoZVsgCCjF1rPYFHTFGOuVFND0UFnqwJdNvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vdOIPlUIB+eG6GJr13zgd4sfJLu931GxmoBCDsQ6vPY=;
 b=mdddlka2juv3udHqfP0Q5/aK9pvm7y1p/c+ZHEY4aJWaovUYr35rzXWZIqhyCtD2p6nPfluUsjIp3P11TgEe+rhMvL2/PJ0EiSGX9CQLo+CE6P/IKKHDPpCI2i82NhpFgI359TBkGdL3ECTkJtug6dt6HwUOT1KMFxOHAu6qEDDiVdPvNe8HictzrPyICGx9ls6mKCrRtwYA1V/T7DzsoNrQzSFKBF3WLZ2V0sO737D5dY4c4C1ycAcdETXwg9MBAfQTspZ976ndIlQLIhHj7S4eCc0guvM1Jt+OeNzGAz2uKOiO9PCjdzYyoIB2pQDw/lmXO5nd268Ss/QtT+CWFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vdOIPlUIB+eG6GJr13zgd4sfJLu931GxmoBCDsQ6vPY=;
 b=SZI2GjG5/CUgVqmrmWebeiu8LhOHpqpLIAeZa2rGOR2q7taEJV50J0OY7b42kD1WfRFtf30WEtiUMGZZvoj0GOFJwcJP33usHjw4V8HL303g844L0hltKeuA/kJlyL2o3WkyePUay+zwiCQYxoOCN5alS45KDKg/yhMdYaoa0aMgl3m6PxgyceI/jgFExbRRbT8Lji8ncsaGhA3Mb1WSVA+EY6FGAHvHoX2ojTYIkxmAEnq1zKPP+Nc+xnZszhdnXR5F/WvBGHPUKApcMD++AIdCAom83Tde8nyg3BbSmD/QNwuEHuZZr+KKJDicjH+w7z7o93imJQPelTF6OCsaig==
Received: from SJ0PR03CA0239.namprd03.prod.outlook.com (2603:10b6:a03:39f::34)
 by LV2PR12MB5895.namprd12.prod.outlook.com (2603:10b6:408:173::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Fri, 1 Jan 2027
 20:38:41 +0000
Received: from MW1PEPF00018894.namprd03.prod.outlook.com
 (2603:10b6:a03:39f:cafe::a0) by SJ0PR03CA0239.outlook.office365.com
 (2603:10b6:a03:39f::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.10 via Frontend Transport; Fri, 1
 Jan 2027 20:38:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 MW1PEPF00018894.mail.protection.outlook.com (10.167.249.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Fri, 1 Jan 2027 20:38:40 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 1 Jan
 2027 12:38:40 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 1 Jan 2027 12:38:39 -0800
Received: from inno-x280 (10.127.8.9) by mail.nvidia.com (10.126.190.182) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Fri, 1 Jan 2027 12:38:34 -0800
Date: Fri, 1 Jan 2027 21:38:31 +0100
From: Zhi Wang <zhiw@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>
CC: <acourbot@nvidia.com>, <airlied@gmail.com>, <simona@ffwll.ch>,
	<ojeda@kernel.org>, <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>,
	<gary@garyguo.net>, <bjorn3_gh@protonmail.com>, <lossin@kernel.org>,
	<a.hindborg@kernel.org>, <aliceryhl@google.com>, <tmgross@umich.edu>,
	<jhubbard@nvidia.com>, <ecourtney@nvidia.com>, <apopple@nvidia.com>,
	<nova-gpu@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<zhiwang@kernel.org>
Subject: Re: [PATCH v2] gpu: nova-core: wait for FSP to become idle before
 sending a command
Message-ID: <20270101213831.76afc01a@inno-x280>
In-Reply-To: <DNZUV90O9XJW.12RFGWMJ38BTF@kernel.org>
References: <20261230093717.210513-1-zhiw@nvidia.com>
	<f1f120c7-263a-4c2a-badf-3237a5e33ffb@kernel.org>
	<20270101123807.5989be20@inno-x280>
	<DNZUV90O9XJW.12RFGWMJ38BTF@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018894:EE_|LV2PR12MB5895:EE_
X-MS-Office365-Filtering-Correlation-Id: 863d5c07-5bca-4dda-dfbc-08df6847383e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|261223233116899003|376014|36860700016|23010399003|1800799024|11063799006|56012099006|4143699003|3023799007|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Y0aCiGFQzz+GavI5ek3HV7KbZ2B2b0N+anKgylSnVbKc0CpxryeMF7fR+Xhx8UXqrxNp9UfZvi2Ji6p5jWHv/yn4FUFVzohYJAu3JV5ztQIfNfdOMKXPuFGBRqLUev0QEL1kqY7KXz2QmJre6Wad36ZwQifHPKWRESwumS1891VjiNcW2nE4gpn/Iu9hH0KVQewW7E7Yrvr31DPszgrUbPoOx7QHfdkhYZ5+jvLB5PWMJkjVDSjiLf6dYQ31lNKyRV1mneLA3sSoRKl9aVnJPKpRie4erPKs5K/UriJwIsC1NESdVTK/cSM5uzkZOyp5ffw+mnD/O0kS7Guu3lToKcK6ZwE0MjXhNxJxBBsMgJXyD9iBNzi8x9fKoYTBFavNzfLHmzkwR5EQfwr0YINDYRXr498p7OZAYfRuL1stz05BgR3a2Lluk4ecgZ4s7HypWQxfqDpkZN26ruHMqAXyw2wySfUXSIXfts0lIOgJoyuSJ2PwWPlnYCKgMrJPPKRCh5X5XkoPiwO6AzGrOvXJR7CB13TWE7GIJj1UiX1QZ12Lf2zbZyEkidLR7BsuNiBNt70lw1+4fh4Kw6AMqMx/MtAyZv/i8/F2k73aV5sS1nvrdB6I98cW221bTbRmBAAvjb/iua1rDN0JJxdDXLRlXQUH7wr5WcQZtxmeII/QQi6XV1jH9oZa5HFKmhi7fmjbOM7jX39+WhHYpfym8bko2w==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(261223233116899003)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Jb3HQlb2cIFw14udG64btfnBWud5qe08KCzciz2PUHw2IeCtYdCFGuIe/eyuQNtDlVuixq/YA7+wVbqtzy+WWuBAXcKGx2U899Cgx1vbEp6ixnHkqS6Scp0dXlZ6WZGm9PiYakwgOLxjwsUPijHyn1IaSsl/fPL1FLEd2Jwxp4r7XndlQACeujxSujvV7j6R7bLOJ+FvgPuNLdAm8wHX87HwjdbZWRoky7wvcyJ+OotDtYU0FTzp5XuYns0am3xRJiHb23YdOKN27mB/Ul9MG8SOGn+OAdrX3+JF+iQHW/JQMQ1bscityPt+k5GgUlilrm+jtNc5k0gI4XI75cvXoBwBqMOyLHzD1TNsW2VZsziIb+2ZFm/k5rGE/mHdnDnvR4Jqpy5b2+P3JazTtFUbLK8Sce9dHdX6ew9I0srGieXrbWCXltOfken3LMtcwFb4
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 20:38:40.4574
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 863d5c07-5bca-4dda-dfbc-08df6847383e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF00018894.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5895

On Fri, 01 Jan 2027 15:57:54 +0100
"Danilo Krummrich" <dakr@kernel.org> wrote:

> On Fri Jan 1, 2027 at 12:42 PM CET, Zhi Wang wrote:

snip

> I'm not very concerned about keeping things aligned with other
> drivers, regardless of whether that's nouveau or OpenRM. The answer
> should generally be what makes the most sense.
> 
> I this case I stumbled over the relation of timeout and polling
> interval.
> 
> An operation reaching the timeout is an error condition, i.e. we
> assert "this must never happen". Whereas the polling rate represents
> a realistic expection for an interval a condition could be met. The
> actual chosen ratio of the two tells me, how important we consider
> the latency.
> 
> Now, in the code introduced here we have ~20.000 iterations before
> reaching the timeout (whereas for for recv_msg() it is ~200
> iterations before timeout).
> 
> As a reader this tells me:
> 
>   1. This operation can realistically take up to ~2s (minus some
> buffer), 2. we expect changes of the conditions with a resolution of
> 100us, 3. we really care about latency, i.e. observing the change in
> condition 100us earlier is valuable.
> 
> So, my question is do those three points really all hold? If not, we
> should change the numbers.

For 2s, IMHO, it is the coarse-gained GPU default timeout value. (In
OpenRM, it is 4s for graphics mode. Maybe we should have FSP MSG
timeout as GPU_DEFAULT_TIMEOUT as OpenRM does)

I tested this patch with Alex's clock boost series on my GB202.
For each pair of commands, I measured the time from the host's ACK
of the first reply until the driver first saw both queues empty.
This includes MMIO and scheduling overhead.

With a 100 us polling interval, I got the following results over
30 probes. 100us looks reasonable to me. Feel free to let me know your
idea.

    Command pair                 Min     Median        Max  Iterations
    CapsQuery -> PRC         27.3 us   444.5 us   984.3 us         1-8
    ClockBoost Enable -> CoT 150.4 us   772.3 us  1120.3 us         2-9

Z.
