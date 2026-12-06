<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:msxsl="urn:schemas-microsoft-com:xslt" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat" exclude-result-prefixes="ixc exsl">
	
	<xsl:template match="/">
		<xsl:for-each select="TBaoThueDTu">
			<xsl:variable name="TBaoThue" select="./TBaoThue"/>
			<xsl:variable name="TTinChung" select="TBaoThue/TTinChung"/>
			<xsl:variable name="NDungTBao" select="TBaoThue/NDungTBao"/>
			<xsl:variable name="ttinVBanCDoi" select="./TTinVBanCDoi"/>
			<html>
				<body>
				<div class="content">
			<table cellpadding="0" cellspacing="0" width="100%">
						<tr style="float:right">
						<td style="float:right">
						<div class="box_mau_so">
										Mẫu số: <b>07/CC</b>
										<br/>
										<i>(Ban hành kèm theo Thông tư
										<br/>
										87/2018/TT-BTC ngày 27/9/2018
										<br/>
										của Bộ Tài chính)</i>
									</div>
						</td>
						</tr>
						</table>
						<br/>
						<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						<span style="text-transform:uppercase"><xsl:value-of select="$TTinChung/CQT/coQuanCapTren"/></span> <br/>
						<span style="font-weight:bold;text-transform:uppercase;font-size:14px;"><xsl:value-of select="$TTinChung/CQT/coQuanCapDuoi"/></span><br/>
						 Số: <xsl:value-of select="$TTinChung/TTinTBaoThue/soTBao"/>
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0; ">
					<span style="font-weight:bold;font-size:14px;">CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM</span><br/>
					<span style="font-weight:bold;font-size:14px;">Độc lập-Tự do-Hạnh phúc</span><br/>
					----------oOo----------<br/>
					<i><xsl:value-of select="$TTinChung/CQT/diaDanh"/>, Ngày <xsl:value-of select="ihtkk:stringDatetime($TTinChung/TTinTBaoThue/ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($TTinChung/TTinTBaoThue/ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($TTinChung/TTinTBaoThue/ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<br/>
					<p style="font-weight:bold;font-size:14px;">QUYẾT ĐỊNH</p>
					<div style="font-weight:bold;">
					Về việc áp dụng cưỡng chế bằng biện pháp<br/>thông báo hóa đơn không còn giá trị sử dụng
					</div>
				</td>
			</tr>
		</tbody>
	</table>
			
			<html>
				<body>
					<div class="content">
					<p class="align-c b" style="text-transform:uppercase;">
					THỦ TRƯỞNG CƠ QUAN BAN HÀNH QUYẾT ĐỊNH CƯỠNG CHẾ
					
					</p>
							<p class="align-j fz18_5px">								
								          Căn cứ Nghị định số 129/2013/NĐ-CP ngày 16/10/2013 của Chính phủ quy định về xử lý vi phạm hành chính về thuế và cưỡng chế thi hành quyết định hành chính thuế;
							</p>
							<p class="align-j fz18_5px">								
								          Căn cứ Thông tư số 215/2013/TT-BTC ngày 31/12/2013 của Bộ Tài chính hướng dẫn về cưỡng chế thi hành quyết định hành chính thuế;
							</p>
							<p class="align-j fz18_5px">
								<xsl:if test="$NDungTBao/TTinCanCuQD/ccQDinh !=''">
									<span>
										          Căn cứ Quyết định  <xsl:value-of select="$NDungTBao/TTinCanCuQD/ccQDinh"/>quy định về chức năng, nhiệm vụ, quyền hạn và cơ cấu tổ chức của cơ quan ban hành quyết định cưỡng chế
									</span>
								</xsl:if>
							</p>
							<p class="align-j fz18_5px">						
								<xsl:if test="$NDungTBao/TTinCanCuQD/ttinCanCuVBan !=''">
									<span>
										          Căn cứ văn bản giao quyền số <xsl:value-of select="$NDungTBao/TTinCanCuQD/ttinCanCuVBan"/>;
									</span>
								</xsl:if>
							</p>
							<p class="align-j fz18_5px">	
								<xsl:if test="$NDungTBao/TTinCanCuQD/ccuTHanhQDHChinhThue !=''">
									<span>
										           <xsl:value-of select="$NDungTBao/TTinCanCuQD/ccuTHanhQDHChinhThue"/>
									</span>
								</xsl:if>
<xsl:if test="$NDungTBao/TTinCanCuQD/ccuTHanhQDHChinhThueSo!=''">
									<span>
									Số <xsl:value-of select="$NDungTBao/TTinCanCuQD/ccuTHanhQDHChinhThueSo"/>
									</span>
								</xsl:if>	
				
								ngày <xsl:value-of select="ihtkk:stringDatetime($NDungTBao/TTinCanCuQD/ccuTHanhQDHChinhThueNgay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($NDungTBao/TTinCanCuQD/ccuTHanhQDHChinhThueNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($NDungTBao/TTinCanCuQD/ccuTHanhQDHChinhThueNgay,'yyyy')"/>

																						
								<xsl:if test="$NDungTBao/TTinCanCuQD/ccuTHanhQDHChinhThueCua !=''">
									<span>
									của<xsl:value-of select="$NDungTBao/TTinCanCuQD/ccuTHanhQDHChinhThueCua"/>
									</span>
								</xsl:if>				
									
							</p>
							<p class="align-j fz18_5px">
								
								<xsl:if test="$NDungTBao/TTinCanCuQD/theoDNghiCua !=''">
									<span>
										          Theo đề nghị của<xsl:value-of select="$NDungTBao/TTinCanCuQD/theoDNghiCua"/>;
									</span>
								</xsl:if>
							</p>
							<p class="align-c fz17px">
								<b>QUYẾT ĐỊNH:</b>
							</p>
							<div>
							          <b>Điều 1. </b>Cưỡng chế bằng biện pháp thông báo hóa đơn không còn giá trị sử dụng để thi hành quyết định hành chính thuế số 
								<xsl:if test="$NDungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueSo !=''">
									<span>
										<xsl:value-of select="$NDungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueSo"/>
									</span>
								</xsl:if>
								Ngày <xsl:value-of select="ihtkk:stringDatetime($NDungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueNgay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($NDungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($NDungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueNgay,'yyyy')"/>
								
								của
								<xsl:if test="$NDungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueCua !=''">
									<span>
										<xsl:value-of select="$NDungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueCua"/>
									</span>
								</xsl:if> đối với: ông (bà)/tổ chức bị cưỡng chế:
								<xsl:if test="$NDungTBao/QuyetDinh/Dieu1/tenDTuongBiCChe !=''">
									<xsl:value-of select="$NDungTBao/QuyetDinh/Dieu1/tenDTuongBiCChe"/>;
								</xsl:if>
							</div>
							<div>
							          Địa chỉ:
							<xsl:if test="$NDungTBao/QuyetDinh/Dieu1/diaChiDTuongBiCChe !=''">
							 <xsl:value-of select="$NDungTBao/QuyetDinh/Dieu1/diaChiDTuongBiCChe"/>;
							</xsl:if>
							</div>
							<div>
							          Mã số thuế:								
							<xsl:if test="$NDungTBao/QuyetDinh/Dieu1/mstDTuongBiCChe !=''">
							 <xsl:value-of select="$NDungTBao/QuyetDinh/Dieu1/mstDTuongBiCChe"/>;
							</xsl:if>
							</div>
							<div>
							          Ngành nghề kinh doanh:								
							<xsl:if test="$NDungTBao/QuyetDinh/Dieu1/nganhKDDTuongBiCChe !=''">
							 <xsl:value-of select="$NDungTBao/QuyetDinh/Dieu1/nganhKDDTuongBiCChe"/>;
							</xsl:if>
							</div>
							
							<div>
							          Lý do bị cưỡng chế:
							<xsl:if test="$NDungTBao/QuyetDinh/Dieu1/lyDoCChe !=''">
								<span>
									<xsl:value-of select="$NDungTBao/QuyetDinh/Dieu1/lyDoCChe"/>;
								</span>
							</xsl:if>
							</div>
							<p class="align-j fz18_5px">
								          <b>Điều 2.</b> Ông (bà)/tổ chức
								<xsl:if test="$NDungTBao/QuyetDinh/Dieu2/ttinDTuongNChinhTHienQD !=''">
									<span>
										<xsl:value-of select="$NDungTBao/QuyetDinh/Dieu2/ttinDTuongNChinhTHienQD"/>
									</span>
								</xsl:if>
								phải nghiêm chỉnh thực hiện Quyết định này và phải chịu mọi chi phí về việc tổ chức thực hiện các biện pháp cưỡng chế theo quy định của pháp luật.
							</p>
							<p class="align-j fz18_5px">
								          <b>Điều 3.</b> Quyết định này có hiệu lực thi hành trong thời hạn 01 năm, kể từ ngày
								<xsl:if test="$NDungTBao/QuyetDinh/Dieu3/ngayHLucQDTu !=''">
									<span>
										<xsl:value-of select="concat(substring($NDungTBao/QuyetDinh/Dieu3/ngayHLucQDTu, 1,2),'/',substring($NDungTBao/QuyetDinh/Dieu3/ngayHLucQDTu, 4,2),'/',substring($NDungTBao/QuyetDinh/Dieu3/ngayHLucQDTu, 7,4))"/>
									</span>
								</xsl:if>
								đến ngày
								<xsl:if test="$NDungTBao/QuyetDinh/Dieu3/ngayHLucQDDen !=''">
									<span>
										<xsl:value-of select="concat(substring($NDungTBao/QuyetDinh/Dieu3/ngayHLucQDDen, 1,2),'/',substring($NDungTBao/QuyetDinh/Dieu3/ngayHLucQDDen, 4,2),'/',substring($NDungTBao/QuyetDinh/Dieu3/ngayHLucQDDen, 7,4))"/>;
									</span>
								</xsl:if>
							</p>
							<p class="align-j fz18_5px">								
								          Quyết định này chấm dứt hiệu lực kể từ ngày đối tượng bị cưỡng chế nộp đủ tiền thuế, tiền phạt tiền chậm nộp tiền thuế, tiền chậm nộp tiền phạt vào NSNN./.
							</p>
						<table style="page-break-inside: avoid;width:100%">
				<tr>
				<td style="width:40%;padding-left:50px;"><span style="font-style:italic;font-weight:bold">Nơi nhận:</span><br/>
						<xsl:for-each select="$NDungTBao/NoiNhan/CTietNoiNhan/tenNoiNhan">
						- <xsl:value-of select="."/><br/>
						</xsl:for-each>
						<xsl:for-each select="$NDungTBao/NoiNhan/CTietLuu/luu">
						- <xsl:value-of select="."/><br/>
						</xsl:for-each>
						</td>
				<td style="width:60%;text-align:center;">
				<xsl:if test="$TTinChung/TTinKy/hThucTL !=''">
				<span style="font-weight:bold;text-transform:uppercase;"><xsl:value-of select="$TTinChung/TTinKy/hThucTL"/>: <xsl:value-of select="$TTinChung/TTinKy/chucDanhCBTTL"/></span><br/>
				</xsl:if>
				<xsl:if test="$TTinChung/TTinKy/hThucKT !=''">
				<span style="font-weight:bold;text-transform:uppercase;">KT: <xsl:value-of select="$TTinChung/TTinKy/chucDanhCBTKT"/></span><br/>
				</xsl:if>
				<xsl:if test="$TTinChung/TTinKy/chucDanhCBTKy !=''">
				<span style="font-weight:bold;text-transform:uppercase;"><xsl:value-of select="$TTinChung/TTinKy/chucDanhCBTKy"/></span><br/>
				
				</xsl:if> (Ký, ghi rõ họ tên và đóng dấu)
				<br/>
				<br/>
				<br/>
				<br/>
				<xsl:value-of select="$TTinChung/TTinKy/tenCBTKy"/>
				</td>
				</tr>
				</table>
						<br/>
						<br/>
						<br/>
						<div align="center">
					<br/>
				<div align="center">
					<table style="page-break-inside: avoid;width:100%">
						<tr>
							<td style="width:40%;"/>			
							<td style="width:60%;text-align:center;">
								<div style="font-weight:bold;">Văn bản chuyển đổi từ văn bản điện tử </div>
								<div>Ngày chuyển đổi: <xsl:if test="$TTinVBanCDoi/NgayCDoi !=''"><xsl:value-of select="ihtkk:stringDatetime($TTinVBanCDoi/NgayCDoi,'dd/mm/yyyy')"/></xsl:if></div>
								<div style="font-weight:bold;">Thông tin người chuyển đổi</div>
								<div style="text-align:center;">(Ký tên, đóng dấu)</div>
								<br/><br/><br/>
								<div><xsl:if test="$TTinVBanCDoi/NguoiCDoi !=''"><xsl:value-of select="$TTinVBanCDoi/NguoiCDoi"/></xsl:if></div>	
							</td>							
						</tr>
					</table>
				</div>
				</div>
					</div>
				</body>
			</html>
		
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</div>
				</body>
			</html>
		</xsl:for-each>
	</xsl:template>
</xsl:stylesheet>