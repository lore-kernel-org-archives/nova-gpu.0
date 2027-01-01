Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798803795;
	b=qIev5K8pc5NGGdyKncg9CCHlr+bsrQQXTWNBLuTzexpEBHCXQaN3X/RVhZcpLx87bv0T
	 DweTawBnv+XjJZVXhflgoLokM8ym7uyHgamG40ztdAnJuvkPb8agHBRItxjzs02wy6733
	 huzthCYx5YLSMBOitBPvpwvWYbuliKAXwMm7uYqv7UPdomck3Pr0P0PzNge0z9I3hXis6
	 hfVdLrLTimQcHgG0mLrj0RcRhkPV7XWlDl3D1sfO+fGjJbSMU6+b2ZkiTEApiH2cCVr53
	 +k4TreX1MksXJnaUBqEpLte4KzsrRXr6CTRt2UTnnpNsxhlt4BFWzs26B2edSvz6ymA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798803795;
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
	bh=Cd52cj1VdmzKTtyxV7/Go7HOMnAqCC1jbaFlrOiAzdo=;
	b=KKXVx6k5CL5U2p2tJogOw9k/MzpqUD5hDQ/0gFbXzTtfGNznvUan0D/9WwWzW3HK16AG
	 o/bujpEhz/LzPJxVpLS8INK0V9YhWZDae0L7VJLa7/Ioh+8MCIt16+xki3wlfYWP04x8y
	 g17vsW2pAh2T7qJjw5FCoT7gTQMIc7S7+2chHIYgLNn3dW0cqHy0qXoFL4VIBYjXLb5Te
	 ph2P9FwiYKV0jypF8jClpGN8f/TR+Yco8AapAehywmSfnEPxUAJopbrvsPbLeBpmJGYiY
	 nLhutRYSs1SpNKVa4nsxfgPgSrv7275SM9Q5bwLDgjCOJ5SKCRzm1CR+7mnPkWQXHLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VeJ093d5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.25
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010025.outbound.protection.outlook.com [52.101.61.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFB8606A683
	for <nova-gpu@lists.linux.dev>; Fri,  1 Jan 2027 11:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABFB8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VeJ093d5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jvbC1OCwvyWYP0snSGjxtcQ3E8QHSYtgr2ooDLi2vSMaVlXDQ4JGv19/+Kjr8LjbEnfYHy3HZ1fq42/zDLM6odJQpOHFpF0X71PbUlHy5g6kX18Sdta6K6kHEIDwHWNzkudVIANufg0oBwbsj18oG9y30ocbccAdY184UggBfCqd3Wf3YXs3pqvxbkK0m/sjUV/PcMKyORB1Sz+pUigDCwuqQolMbbCIYtXVwgI+7jHHlAacCuZdCyCkhePiJTeAfNvYV5ovZ23USV5KIO92TJBRlAHhfB88g/FLGmXMtMTzhzT8lfnEK4YxO/A5fDcu+wBLPetlaAcFsDawBzaiLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cd52cj1VdmzKTtyxV7/Go7HOMnAqCC1jbaFlrOiAzdo=;
 b=EGIjUAD7PRPIAuNZr+OClGh4p34MdVcypx+KbISxaXF1cUHRprdXpBUGArekaiKHolzMRwpXyg1tGc1f+n39Sg9/i33vGP07LvcPnPp8yxJHNqK429GUjkk090KULOvGhwvNaUzwKzD/+ac6LW/votELOSjj9BoDXF6QhwPmdCVxcE5pNZWyO1nRbfsgb3Y/3FfsNAWvT262P97odkt6rjXnndL/TN0PKYuUQ7P48/qFCNiNTlW7zQ6tXD0dbIITtx8whh4lCzU/3q+inJab607InEm9izfEP1qs57IhYFZtr1Qhs2xEpZXB1Fn8E+i+8omwoZnAw1BicVuFmseVTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cd52cj1VdmzKTtyxV7/Go7HOMnAqCC1jbaFlrOiAzdo=;
 b=VeJ093d5D3SrsVqLgTpJCZr7KmKYPseLNDSCX651XISgW5G6b1aLLrWEE99rs/4bGVB8Us2yoa49oG9omyc3UisJN+vI6gq7tjhnLlgg6FB2NUnWAi7+dz3EyhNDFL8TzVrA+f/d7kdq3Zif7VwGFDks0BcnIbgpD1G+0jj6GJvRBFJyW91PlIh+UY6DBSEYPHz/AnCo4dRyE5ejgrdcJEoMuctbAChhNvgM8Fw4iZgqmAF+xvJ6TkScYnTUlz4T1IbLr2LC1fL7T44ACa02lZj0DzyOiQlv8BIe8SmHo/jN23azvWLWVUN8eAw6idxlEE1gIf3kDuiJq0Ab2yCr7A==
Received: from PH8P220CA0030.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:348::15)
 by CY8PR12MB7171.namprd12.prod.outlook.com (2603:10b6:930:5c::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Fri, 1 Jan
 2027 11:43:09 +0000
Received: from MW2PEPF00014677.namprd04.prod.outlook.com
 (2603:10b6:510:348:cafe::6e) by PH8P220CA0030.outlook.office365.com
 (2603:10b6:510:348::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.10 via Frontend Transport; Fri, 1
 Jan 2027 11:43:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 MW2PEPF00014677.mail.protection.outlook.com (10.167.249.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Fri, 1 Jan 2027 11:43:08 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 1 Jan
 2027 03:42:56 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 1 Jan 2027 03:42:55 -0800
Received: from inno-x280 (10.127.8.10) by mail.nvidia.com (10.126.190.181)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Fri, 1 Jan 2027 03:42:50 -0800
Date: Fri, 1 Jan 2027 12:42:47 +0100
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
Message-ID: <20270101123807.5989be20@inno-x280>
In-Reply-To: <f1f120c7-263a-4c2a-badf-3237a5e33ffb@kernel.org>
References: <20261230093717.210513-1-zhiw@nvidia.com>
 <f1f120c7-263a-4c2a-badf-3237a5e33ffb@kernel.org>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW2PEPF00014677:EE_|CY8PR12MB7171:EE_
X-MS-Office365-Filtering-Correlation-Id: 35bb19bc-d2a3-43f5-f062-08df67fc67ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|7416014|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|4143699003|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	85gsSEduMfOGClzEsvQqQeFEX06Y39njsfaknd7V1ZkeK2WuNS74yqMtqOvpJhPiZRqsRt3VN3o9DLtmtxHHJlgQhXqITe9RbhmAlLlBzdHedAWMSBld1rrPlzKQ4ww7NbUgzIh9YHAJZNUU7E54nluQJPDqJPaFOrk1kvGrLfOqQ6ex2oMsDPeu+JUuhs2Hrv8hKKePTFROsP64DEvpN9YfgNRLvmT/9bqPj1rZUc/rI6hlrAS825AFMJHyDuoGteOm6D57braIQI3o/qnqzcuc7QyT3bKtI5jNho3KjdzW/UzMcg3eOcZm/z3T1GVj4alAlyKFv56LDyPaB+GwyvBXlEG5rwmqMfbczHl56cmVOgk3qmPedSJDZSCPZmgAE2b58M4Z3N8fJcWoMMgKZ2a5n+4YyDR6xa5m/JaxvJRhj3tjL9nnQ6js4FcQMWJuvp+ujHn3aQF7s4GAbuicatrQIZHsVKN2HoA3Ch4De4oKQnPVCmbnkOQ6xc7WGM6VP1oDHVmGxkq2C7Py0S1BU1eP8QEr+B4Q3aZtiMa/WWf7d29/HkoWk5tOF6of5zjtT1BaVi0wD+44CTiJXaxOoNhi5qMQoRGBdkaCLUzwm+LwTmUA9OFcBmfSHmmuS3yiMLPmjG7Wxvs0YIjP/xJeULGpC9bz8MlGrS3LHElooHvcGPNRuCFIQzXmj4G0ICath21HpVNrqcQiAw7SoCtgvA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(7416014)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6fIHA/UOXY3C2VYuTW6gVhwPGlDrfYHesO1HkzZ3K5cPzlpdu8ZQBQlvv3zas51kRI8hsSjy5broGwEtVdI31I97ApfYs16cGJ49xJOGKzHWRT2hOIpSop5oOVm1MWL4A2TCBIz/HYwRLLQGqkguq0Ezbvgrpcz7VondLsB8oYKEJzfvV7yjhj6sot4MU9LLiiw/QCT/c9PPrceIioRJVvb9K8veGOgIqcK3NHzyrLbtmmJ8JeUQJrJAA8YJUJHEq9WX0y+vEiynTcxFMGe2oDTn0GmEXAQas9YJfFKN897EbD3qZIKfJCwQOcPyWpX1YqEqI49Ys9M3emQIt8E+PeEHqSRzTYhXL5s3/5EZE2CMl27CgrAPqhPHtgVes5mlcFEf2g0cHifDoJLd8tIW/klvXzwwexeDdoT1rZpALJg4v4ShVyAGzgnbFmxT0jmf
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 11:43:08.3064
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35bb19bc-d2a3-43f5-f062-08df67fc67ff
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW2PEPF00014677.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7171

On Wed, 30 Dec 2026 16:26:13 +0100
Danilo Krummrich <dakr@kernel.org> wrote:

> On 12/30/26 10:37 AM, Zhi Wang wrote:
> >      /// Writes `packet` to FSP EMEM and updates the queue pointers
> > to notify FSP.
> > +    /// Waits for both queues to become empty before writing
> > `packet`. Returns `ETIMEDOUT` if
> > +    /// either queue remains busy.
> >      ///
> >      /// Returns `EINVAL` if `packet` is empty or its length is not
> > 4-byte aligned. pub(crate) fn send_msg(&mut self, packet: &[u8]) ->
> > Result { if packet.is_empty() {
> >              return Err(EINVAL);
> >          }
> > +        read_poll_timeout(
> > +            || Ok(self.is_idle()),
> > +            |&idle| idle,
> > +            Delta::from_micros(100),
>=20
> In recv_msg() we use the same timeout, but a 10ms interval to recheck
> (which seems reasonable).
>=20
> Given that we expect a much lower latency here, is the timeout still
> a good fit?
>=20
> > +            Delta::from_millis(FSP_MSG_TIMEOUT_MS),
>=20

OpenRM uses GPU_TIMEOUT_DEFAULT for both waiting for the FSP queues
to become empty [1] and waiting for a response [2].

I followed the same approach here and reused the existing 2-second
FSP message timeout introduced by John=E2=80=98s FSP patches.

Should we try to keep the timeout behavior aligned with OpenRM as
much as possible? If so, I think it would make sense to introduce
a common set of timeout constants in nova-core, similar to what
OpenRM does, while tuning the polling intervals on a case-by-case
basis.

I'd appreciate some architectural feedback on this.

[1]https://github.com/NVIDIA/open-gpu-kernel-modules/blob/620.85.02/src/nvi=
dia/src/kernel/gpu/fsp/kern_fsp.c#L354-L374
[2]https://github.com/NVIDIA/open-gpu-kernel-modules/blob/620.85.02/src/nvi=
dia/src/kernel/gpu/fsp/kern_fsp.c#L736-L748

> The only other user of this is recv_msg() and it also calls
> Delta::from_millis() on it.
>=20
> Can we just remove FSP_MSG_TIMEOUT_MS and instead define
> FSP_MSG_TIMEOUT as Delta?
>=20

Sure. Will update it in v3.

> > +        )?;

