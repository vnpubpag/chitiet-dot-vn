<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_07_TEM_TT31">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					
					<td style="width:60%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập - Tự do - Hạnh phúc</b>
						<br/>-------------------
						<br/>
					
					</td>
					<td style="width:15% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="tentkhai">
					<br/>		
		
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
						<br/>-------------------------
												
					</td>
					
				</tr>
				<tr>
				   <td class="align-c">
					<b>Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b>
					</td>
				</tr>
				<tr>
					<td>
					<br/>
					Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					
					</td>
				</tr>
				<tr>
					<td>
					Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					
					</td>
				</tr>
			</table>
					
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_07_TEM_TT23">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	
	<div class="footer_div">
		<table with="100%">
		<tr>
				<td width="35%">
					<br/>
					<b/>
				</td>
				<td width="25%"/>
				<td width="55%" class="align-c">
				<br/>
				<i><xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>, ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
		</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="25%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b>
					<br/>
					<i> (Chữ ký số, chữ ký điện tử của người nộp thuế)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="35%"/>
				<td width="25%"/>
				<td width="55%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
     
	<xsl:template match="/">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		 <xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 93/2026/TT-BTC ngày 01 tháng 7 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_07_TEM_TT31">
		<xsl:with-param name="mauTKhai" select="'07/TEM'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		<table width="100%">
			<tr>
				<td class="align-r">
					<i>Đơn vị tính: Tem</i>
				</td>
			</tr>
		</table>
			<table class="tkhai_table">		
					
				
					<tr>
						   <td rowspan="3" class="align-c"><b>STT</b></td>
						   <td rowspan="3" class="align-c"><b>Tên loại tem</b></td>
						   <td rowspan="3" class="align-c"><b>Ký hiệu mẫu tem</b></td>
						   <td rowspan="3" class="align-c"><b>Ký hiệu tem</b></td>
						   <td colspan="3" class="align-c"><b>Tồn đầu kỳ</b></td>
						   						   
						   <td rowspan="3" class="align-c"><b>Mua trong kỳ</b></td>
							<td rowspan="3" class="align-c"><b>Tổng tem sử dụng, mất, cháy, hỏng</b></td>	
						   
							<td colspan="5" class="align-c"><b>Trong đó</b></td>
							<td rowspan="3" class="align-c"><b>Hủy trong kỳ</b></td>
							<td colspan="3" class="align-c"><b>Tồn cuối kỳ</b></td>
					</tr>
					<tr>
							<td rowspan="2" class="align-c"><b>Tổng tem</b></td>
						   <td rowspan="2" class="align-c"><b>Tem sử dụng được</b></td>
						    <td rowspan="2" class="align-c"><b>Tem hỏng còn trạng thái vật lý</b></td>
							<td rowspan="2" class="align-c"><b>Sử dụng</b></td>
							<td rowspan="2" class="align-c"><b>Mất, cháy</b></td>
							<td colspan="3" class="align-c"><b>Hỏng</b></td>
							<td rowspan="2" class="align-c"><b>Tổng tem</b></td>
							<td rowspan="2" class="align-c"><b>Tem sử dụng được</b></td>
							<td rowspan="2" class="align-c"><b>Tem hỏng còn trạng thái vật lý</b></td>
						   
					</tr>
					<tr>
							<td class="align-c"><b>Tổng</b></td>
						   <td class="align-c"><b>Còn trạng thái vật lý</b></td>
						    <td class="align-c"><b>Không còn trạng thái vật lý</b></td>
						   
					</tr>
					<tr>
						   <td class="align-c"><b>(1)</b></td>
						   <td class="align-c"><b>(2)</b></td>
						   <td class="align-c"><b>(3)</b></td>
						   <td class="align-c"><b>(4)</b></td>
						   <td class="align-c"><b>(5)=(6)+(7)</b></td>
						   <td class="align-c"><b>(6)</b></td>
						   <td class="align-c"><b>(7)</b></td>
						   <td class="align-c"><b>(8)</b></td>
						   <td class="align-c"><b>(9)=(10)+(11)+(12)</b></td>
						   <td class="align-c"><b>(10)</b></td>
						   <td class="align-c"><b>(11)</b></td>
						   <td class="align-c"><b>(12)=(13)+(14)</b></td>
						   <td class="align-c"><b>(13)</b></td>
						   <td class="align-c"><b>(14)</b></td>
						   <td class="align-c"><b>(15)</b></td>
						   <td class="align-c"><b>(16)=(17)+(18)</b></td>
						   <td class="align-c"><b>(17)=(6)+(8)-(9)</b></td>
						   <td class="align-c"><b>(18)=(7)+)13)-(15)</b></td>
						   
													
					</tr>
					<xsl:for-each select="$tkchinh/BangTem/ChiTietTem">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows"/></td>
									<td class="align-l"><xsl:value-of select="tenTemDT"/></td>
									
									<td class="align-c"><xsl:value-of select="kyHieuMauTem"/></td>
									<td class="align-c"><xsl:value-of select="kyHieuTem"/></td>									
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tonDauKy_TongTem)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tonDauKy_TemSD)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tonDauKy_TemhongconVL)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(slMuaTrongKy)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tongSuDung)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(temSuDung)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(temMatChay)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tongTemHong)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(hongConTTVL)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(hongKhongConTTVL)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(huyTrongKy)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tongTonCuoiKy)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(temSDTonCuoiKy)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(temHongConTTVLTonCuoiKy)"/></td>
											
								 	
								</tr>
					</xsl:for-each>
													 
			</table>
			
		</div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_07_TEM_TT23"/>
		
		
<div id="sigDiv"/>
</td>
</tr>
</table>		


	</xsl:template>		
</xsl:stylesheet>