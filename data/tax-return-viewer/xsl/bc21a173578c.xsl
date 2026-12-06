<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-pluc142GTGT_TTS">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<!--<xsl:param name="tenPL"/>-->
		<xsl:param name="tenPLGTGT"/>
		<xsl:param name="ghiChuPL"/>
		<xsl:variable name="kkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue"/>	
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
				<!--<tr>
					
					<td style="width:17% vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>(<i>
									<xsl:value-of select="$moTaBieuMau"/>
								</i>)
                    </div>
						</div>
					</td>
				</tr>-->
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<!--<xsl:value-of select="$tenPL"/>-->
							<xsl:if test="ihtkk:stringDatetime($kkthue/kyKKhaiDenNgay,'yyyy')='2024'">GIẢM THUẾ GIÁ TRỊ GIA TĂNG THEO NGHỊ QUYẾT SỐ 142/2024/QH15 
							</xsl:if>
							<xsl:if test="ihtkk:stringDatetime($kkthue/kyKKhaiDenNgay,'mm')&lt;='06'and ihtkk:stringDatetime($kkthue/kyKKhaiTuNgay,'mm')&gt;='01'and ihtkk:stringDatetime($kkthue/kyKKhaiTuNgay,'yyyy')&gt;='2025'">GIẢM THUẾ GIÁ TRỊ GIA TĂNG THEO NGHỊ QUYẾT SỐ 174/2024/QH15 
							</xsl:if>
							<xsl:if test="ihtkk:stringDatetime($kkthue/kyKKhaiDenNgay,'mm')&lt;='12'and ihtkk:stringDatetime($kkthue/kyKKhaiTuNgay,'mm')&gt;='07'and (ihtkk:stringDatetime($kkthue/kyKKhaiTuNgay,'yyyy')&gt;='2025' or ihtkk:stringDatetime($kkthue/kyKKhaiTuNgay,'yyyy')&gt;='2026')">GIẢM THUẾ GIÁ TRỊ GIA TĂNG THEO NGHỊ QUYẾT SỐ 204/2025/QH15 
							</xsl:if>
							
							
							
							
							
							
							<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='D' and ihtkk:stringDatetime($kkthue/kyKKhaiDenNgay,'yyyy')&gt;='2025'and ihtkk:stringDatetime($kkthue/kyKKhaiDenNgay,'mm')&lt;='06' and ihtkk:stringDatetime($kkthue/kyKKhaiTuNgay,'yyyy')&lt;='2024'">GIẢM THUẾ GIÁ TRỊ GIA TĂNG THEO NGHỊ QUYẾT SỐ 142/2024/QH15 VÀ NGHỊ QUYẾT SỐ 174/2024/QH15
							</xsl:if>
							<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='D' and ihtkk:stringDatetime($kkthue/kyKKhaiDenNgay,'mm')&lt;='12'and ihtkk:stringDatetime($kkthue/kyKKhaiTuNgay,'mm')&gt;='01'and ihtkk:stringDatetime($kkthue/kyKKhaiTuNgay,'yyyy')&gt;='2025'">GIẢM THUẾ GIÁ TRỊ GIA TĂNG THEO NGHỊ QUYẾT SỐ 174/2024/QH15 VÀ NGHỊ QUYẾT SỐ 204/2025/QH15
							</xsl:if>
<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='D' and ihtkk:stringDatetime($kkthue/kyKKhaiDenNgay,'yyyy')&gt;='2026'and ihtkk:stringDatetime($kkthue/kyKKhaiDenNgay,'mm')&lt;='12' and ihtkk:stringDatetime($kkthue/kyKKhaiTuNgay,'yyyy')&lt;='2024'">GIẢM THUẾ GIÁ TRỊ GIA TĂNG THEO NGHỊ QUYẾT SỐ 142/2024/QH15 VÀ NGHỊ QUYẾT SỐ 174/2024/QH15 VÀ NGHỊ QUYẾT SỐ 204/2025/QH15
							</xsl:if>
							
							
							
							
							
						</b>
					</td>
				</tr>
				<!-- <tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPLGTGT"/>
						</b>
					</td>
				</tr>-->
				<tr>					
				<td class="align-c" colspan="3">
				<i>
				<xsl:value-of select="$ghiChuPL"/>
				</i>
				</td>
				</tr>
				<!-- end -->
				<tr>
					<td class="align-c" colspan="3">
						<i>(Kèm theo Tờ khai thuế GTGT Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>)</i>
					</td>
				</tr>
				
				<tr>
					<td class="align-l">
					<br/>
				
						[01] Tên người nộp thuế:
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l">
						[02] Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td class="align-l">
							[03] Tên đại lý thuế (nếu có): 
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td class="align-l">
							[04] Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td class="align-l">
							[03] Tên đại lý thuế (nếu có):
						</td>
					</tr>
					<tr>
						<td class="align-l">
							[04] Mã số thuế: </td>
					</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_PL114">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue"/>
	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về thông tin đã khai./. </span>
	<div class="footer_div">
		<table width="100%">
			<tr>
				<td/>
				<td/>
				<td>                         Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></td>
			</tr>
			<tr>
				<td width="30%">
				<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
					<td colspan="1" width="25%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
	
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>

				<td colspan="1" width="45%" align="center">
				<b>NGƯỜI NỘP THUẾ hoặc  <br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
				</td>
			</tr>
			<tr>
				
				<td>
					Họ và tên: <br/>
					Chứng chỉ hành nghề số:
				</td>
				
				<td>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
	
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
		
					<td class="align-c">
					
				
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
			
				
			</tr>
	
			<tr>
				
				<td/>
				<td/>
				<td class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC  ngày 6/11/2013 của  Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
				
      <!-- Phụ lục PL_NQ101_GTGT -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_NQ142_GTGT">	
		<xsl:variable name="pl_nq101" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_NQ142_GTGT"/>
			
		<xsl:call-template name="tkhaiHeader-pluc142GTGT_TTS">
		<xsl:with-param name="mauTKhai" select="''"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'GIẢM THUẾ GIÁ TRỊ GIA TĂNG THEO NGHỊ QUYẾT SỐ 142/2024/QH15'"/>
		<xsl:with-param name="ghiChuPL" select="''"/>
	  </xsl:call-template>
			<div class="ndungtkhai_div">	
			<div class="content">
		     	<div class="donvitien"> <i>Đơn vị tiền: đồng Việt Nam</i></div>
				<td class="align-l">I. Hàng hóa, dịch vụ mua vào trong kỳ được áp dụng mức thuế suất thuế giá trị gia tăng 8% (áp dụng cho người nộp thuế kê khai theo phương pháp khấu trừ thuế)</td>
				<table class="tkhai_table">
							<tr>
							   <td class="align-c"><b>STT</b></td>
							   <td class="align-c"><b>Tên hàng hóa, dịch vụ</b></td>
							   <td class="align-c"><b>Giá trị hàng hóa, dịch vụ mua vào chưa có thuế GTGT được khấu trừ trong kỳ</b></td>
							  
							   <td class="align-c"><b>Thuế GTGT của hàng hóa, dịch vụ mua vào được khấu trừ trong kỳ</b></td>
							</tr>
                            <tr>
								<td class="align-c">(1)</td>
								<td class="align-c">(2)</td>
								<td class="align-c">(3)</td>
								<td class="align-c">(4)</td>
								
							</tr>
							<xsl:for-each select="$pl_nq101/HH_DV_MuaVaoTrongKy/BangKeTenHHDV">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="tenHHDVMuaVao"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(giaTriHHDVMuaVao)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueGTGTHHDV)"/></td>
							  </tr>
							</xsl:for-each>
                           <tr>
                               <td/>
                               <td class="align-c"><b>Tổng cộng:</b></td>
                               
                               <td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($pl_nq101/HH_DV_MuaVaoTrongKy/tongCongGiaTriHHDVMuaVao)"/></b></td>
                               
                               <td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($pl_nq101/HH_DV_MuaVaoTrongKy/tongCongThueGTGTHHDV)"/></b></td>
                               
        				</tr>
					</table>  
				
				<td class="align-l">II. Hàng hóa, dịch vụ bán ra trong kỳ</td>
						<table class="tkhai_table">
							<tr>
							   <td class="align-c"><b>STT</b></td>
							   <td class="align-c"><b>Tên hàng hóa, dịch vụ</b></td>
							   <td class="align-c"><b>Doanh thu hàng hóa, dịch vụ chịu thuế</b></td>
							   <td class="align-c"><b>Tỷ lệ tính thuế GTGT theo quy định</b></td>
							   <td class="align-c"><b>Tỷ lệ tính thuế GTGT sau giảm</b></td>
							   <td class="align-c"><b>Thuế GTGT của hàng hóa, dịch vụ bán ra được giảm</b></td>
							</tr>
                            <tr>
								<td class="align-c">(1)</td>
								<td class="align-c">(2)</td>
								<td class="align-c">(3)</td>
								<td class="align-c">(4)</td>
								<td class="align-c">(5)=(4)x80%</td>
								<td class="align-c">(6)=(3)x[(4)-(5)]</td>
							</tr>
							<xsl:for-each select="$pl_nq101/HH_DV_BanRaTrongKy/BangKeTenHHDV">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="tenHHDV"/></td>
							 
							 
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(giaTriHHDV)"/></td>
							  <td class="align-c"><xsl:value-of select="ihtkk:formatNumber(thueSuatTheoQuyDinh)"/></td>
							  <td class="align-c"><xsl:value-of select="ihtkk:formatNumber(thueSuatSauGiam)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueGTGTDuocGiam)"/></td>
							  </tr>
							</xsl:for-each>
                           <tr>
                               <td/>
                               <td class="align-c"><b>Tổng cộng:</b></td>
                               
                               <td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($pl_nq101/HH_DV_BanRaTrongKy/tongCongGiaTriHHDV)"/></b></td>
                               <td/>
                                <td/>
                               <td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($pl_nq101/HH_DV_BanRaTrongKy/tongCongThueGTGTDuocGiam )"/></b></td>
                               
        				</tr>
					</table>  
					<tr>
                               <td/>
                               <td class="align-c">III. Chênh lệch thuế GTGT của hàng hoá, dịch vụ bán ra và mua vào trong kỳ được áp dụng mức thuế suất thuế giá trị gia tăng 8%: <b>[09] = [08] - [06]: </b></td>
                               
                               <td class="align-r"> <xsl:value-of select="ihtkk:formatNumber($pl_nq101/ChenhLech/ct9)"/> đồng</td>
                              
                               
        				</tr>
		      </div>
			</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  			
			<xsl:call-template name="tkhaiFooter_PL114"/>	
<div id="sigDiv"/>
</td>
</tr>
</table>
</xsl:if>		
		<!-- Kết thúc PL_NQ101_GTGT -->
		
	</xsl:template>		
</xsl:stylesheet>