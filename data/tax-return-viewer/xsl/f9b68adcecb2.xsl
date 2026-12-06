<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_03_DL_HDDT">
		<xsl:param name="MSo"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
							<div class="bieu_mau_div" style="width: 30%; float: right;">
						<div>Mẫu số: <b>
								<xsl:value-of select="$MSo"/>
							</b>

					</div>
						</div>
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top"/>
				</tr>
				<tr>
					<td class="tentkhai">
						Tờ Khai
					</td>
				</tr>
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($ttchunghddt/Ten,$smallcase,$uppercase)"/>
					</td>
				</tr>
				
				
			</table>
			<br/>
			<table class="ttinnnt_table">
			    <tr>
					<td>
						[01] Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhaihddt,$kieuKyhddt,$ttchunghddt/NLap,$ttchunghddt/NLap)"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						[02] Tên người nộp thuế: <xsl:value-of select="TKhai/DLTKhai/TTChung/TNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						[03] Mã số thuế: <xsl:value-of select="TKhai/DLTKhai/TTChung/MST"/>
					</td>
				</tr>
				<tr>
					<td>
						[04] Tên đại lý thuế (nếu có): <xsl:value-of select="TKhai/DLTKhai/TTChung/TDLThue"/>
					</td>
				</tr>
				<tr>
					<td>
						[05]  Mã số thuế<xsl:value-of select="TKhai/DLTKhai/TTChung/MSTDLThue"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_03_DL_HDDT">
	<xsl:variable name="kskthue" select="TKhai/DLTKhai/TTChung"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./ </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i><xsl:value-of select="$kskthue/DDanh"/>,	ngày <xsl:value-of select="substring-before($kskthue/NLap,&quot;/&quot;)"/> tháng <xsl:value-of select="substring-before(substring-after($kskthue/NLap,&quot;/&quot;),&quot;/&quot;)"/> năm <xsl:value-of select="substring($kskthue/NLap,7,10)"/></i>
				
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					<br/> <br/>
					
				</td>
				<td colspan="1" width="30%">
					<!-- <xsl:value-of select="$kskthue/TDLThue"/> -->
					 <br/>
				</td>
		
				<td width="50%" class="align-c">
				<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI ĐIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
				<br/>
				<i>Chữ ký số, chữ ký điện tử của người nộp thuế</i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="ndtkhaihddt" select="TKhai/DLTKhai/NDTKhai"/>
	<xsl:variable name="moTaBieuMau" select="''"/>
	<xsl:variable name="ghiChuPL" select="''"/>
	  <xsl:call-template name="tkhaiHeader_03_DL_HDDT">
		<xsl:with-param name="MSo" select="'03/DL-HDDT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
		   <div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c" rowspan="2"><b>STT</b></td>
						   <td class="align-c" colspan="5"><b>Hóa đơn, chứng từ bán ra</b></td>
						   <td class="align-c" rowspan="2"><b>Tên người mua</b></td>
						   <td class="align-c" rowspan="2"><b>Mã số thuế người mua</b></td>
						   <td class="align-c" rowspan="2"><b>Doanh thu chưa có thuế GTGT</b></td>
						   <td class="align-c" rowspan="2"><b>Thuế GTGT</b></td>
						   <td class="align-c" rowspan="2"><b>Ghi chú</b></td>						   						   						   						   						   
						 </tr>
						 <tr>
						   <td class="align-c"><b>Tên loại hóa đơn</b></td>
						   <td class="align-c"><b>Ký hiệu mẫu số hóa đơn</b></td>
						   <td class="align-c"><b>Ký hiệu hóa đơn</b></td>
						   <td class="align-c"><b>Số hóa đơn</b></td>
						   <td class="align-c"><b>Ngày, tháng, năm lập hóa đơn </b></td>
						 </tr>
						 <tr>
						   <td class="align-c">(1)</td>
						   <td class="align-c">(2)</td>
						   <td class="align-c">(3)</td>
						   <td class="align-c">(4)</td>
						   <td class="align-c">(5)</td>
						   <td class="align-c">(6)</td>
						   <td class="align-c">(7)</td>
						   <td class="align-c">(8)</td>						   
						   <td class="align-c">(9)</td>
						   <td class="align-c">(10)</td>
						   <td class="align-c">(11)</td>						   
						 </tr>	
						 
						 <xsl:for-each select="$ndtkhaihddt/TTSuat">
						 <xsl:variable name="currentRows" select="position()"/>
						      <tr>
							     <td class="align-l"><xsl:value-of select="$currentRows"/>.</td>							     
							    <xsl:if test="TSuat = 'KCT'">
							    	<td class="align-l" colspan="10">Hàng hóa, dịch vụ không chịu thuế giá trị gia tăng (GTGT):</td>
							    </xsl:if>
							     <xsl:if test="TSuat = '0%'">
							    	<td class="align-l" colspan="10">Hàng hóa, dịch vụ chịu thuế suất GTGT 0%:</td>
							    </xsl:if>
							     <xsl:if test="TSuat = '5%'">
							    	<td class="align-l" colspan="10">Hàng hóa, dịch vụ chịu thuế suất thuế GTGT 5%:</td>
							    </xsl:if>
								<xsl:if test="TSuat = '8%'">
							    	<td class="align-l" colspan="10">Hàng hóa, dịch vụ chịu thuế suất thuế GTGT 8%:</td>
							    </xsl:if>
							     <xsl:if test="TSuat = '10%'">
							    	<td class="align-l" colspan="10">Hàng hóa, dịch vụ chịu thuế suất thuế GTGT 10%:</td>
							    </xsl:if>
							     <xsl:if test="TSuat = 'KKKNT'">
							    	<td class="align-l" colspan="10">Hàng hóa, dịch vụ không kê khai, tính nộp thuế GTGT:</td>
							    </xsl:if>
							     <xsl:if test="substring-before(TSuat,':') = 'KHAC'">
                                <td class="align-l" colspan="10">Thuế suất khác: <xsl:value-of select="substring-after(TSuat,':')"/></td>
                            </xsl:if>
	          				 </tr>
	          				 <xsl:for-each select="DSHDon/HDon">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td class="align-l"><xsl:value-of select="TenLoaiHDon"/></td>
								  <td class="align-l"><xsl:value-of select="KyHieuMau"/></td>
								  <td class="align-l"><xsl:value-of select="KyHieu"/></td>
								  <td class="align-l"><xsl:value-of select="SoHoaDon"/></td>
	      						  <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(NgayLap,'dd/mm/yyyy')"/></td>
								  <td class="align-l"><xsl:value-of select="TenNguoiMua"/></td>
								  <td class="align-l"><xsl:value-of select="MSTNguoiMua"/></td>
								  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(DoanhThu)"/></td>
								  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueGTGT)"/></td>
	      						  <td class="align-l"><xsl:value-of select="GhiChu"/></td>			
								 </tr>
							</xsl:for-each>	
							<tr>
								<td colspan="8" class="align-l"><b>          Tổng cộng</b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(TgDTCThue)"/></b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(TgTGTGT)"/></b></td>
								<td class="align-c"/>
							</tr>			 
	          				 
	          				 
						 </xsl:for-each>					 
												
						<tr>
						    <td class="align-l" colspan="11">  <b>Tổng doanh thu hàng hóa, dịch vụ bán ra chịu thuế GTGT (*) </b>: <b><xsl:value-of select="ihtkk:formatNumber($ndtkhaihddt/TgDThu)"/></b></td>

						</tr>
						<tr>
						    <td class="align-l" colspan="11">  <b>Tổng số thuế GTGT của hàng hóa, dịch vụ bán ra (**)</b>: <b><xsl:value-of select="ihtkk:formatNumber($ndtkhaihddt/TgThue)"/></b></td>
						</tr> 
 			 </table>
		 </div>		
      </div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_03_DL_HDDT"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		
 	</xsl:template>		
</xsl:stylesheet>