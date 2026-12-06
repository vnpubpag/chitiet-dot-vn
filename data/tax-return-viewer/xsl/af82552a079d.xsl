<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader-Pluc01-TBH-TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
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
					<td class="align-c"><b>HỢP ĐỒNG TÁI BẢO HIỂM,CHỨNG TỪ TÁI BẢO HIỂM THEO TỔ CHỨC TÁI BÁO HIỂM NƯỚC NGOÀI</b> 
					<br/><i>(Kèm theo Tờ khai thuế mẫu: 01/TBH)</i>
					</td>
				</tr>
				
				<!-- <tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr> -->
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='M'">
							<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>		
			</table>
			<br/>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_TT89">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ nghiệp vụ chuyên môn về thuế số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 06 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:variable name="ghiChuPL" select="''"/>
	  <!-- Phụ lục 01-1/TBH TT89 -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_01-1_TBH_TB"/>	
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_01-1_TBH_TB"/>
			<xsl:call-template name="tkhaiHeader-Pluc01-TBH-TT89">
		<xsl:with-param name="mauTKhai" select="'01-1/TBH'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'HỢP ĐỒNG TÁI BẢO HIỂM, CHỨNG TỪ TÁI BẢO HIỂM THEO TỔ CHỨC NHẬN TÁI BẢO HIỂM NƯỚC NGOÀI'"/>
		<xsl:with-param name="ghiChuPL" select="' (Kèm theo Tờ khai thuế mẫu: 01/TBH)'"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		<div class="content">
		<table>
			<tr>
				<td>
					<table class="tkhai_table">
								 <thead>
								  <tr>
								   <td rowspan="2" class="align-c"><b>STT</b></td>
								   <td rowspan="2" class="align-c"><b>Tên tổ chức nhận tái bảo hiểm nước ngoài</b></td>
								   <td rowspan="2" class="align-c"><b>Nước cư trú</b></td>
								   <td rowspan="2" class="align-c"><b>Địa chỉ trụ sở chính ở nước ngoài</b></td>
								   <td rowspan="2" class="align-c"><b>Loại Hợp đồng</b></td>
								   <td colspan="2" class="align-c"><b>Hợp đồng/Chứng từ tái bảo hiểm</b></td>
								   <td colspan="2" class="align-c"><b>Thời gian thực hiện hợp đồng</b></td>
								   <td rowspan="2" class="align-c"><b>Phí bảo hiểm</b></td>
								   <td rowspan="2" class="align-c"><b>Doanh thu từ hoạt động tái bảo hiểm</b></td>
								  </tr>
								  <tr>
								   <td class="align-c"><b>Số</b></td>
								   <td class="align-c"><b>Ngày</b></td>
								   <td class="align-c"><b>Từ ngày</b></td>
								   <td class="align-c"><b>Đến ngày</b></td>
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
								 </thead>
								 
						<xsl:for-each select="$pl01/Tentochuc">
							<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-l"><xsl:value-of select="$currentRows"/>.</td>
									<td class="align-l"><xsl:value-of select="ten_ToChuc"/></td>
									<td/>
									<td/>
									<td/>
									<td/>
									<td/>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
						<xsl:for-each select="ChiTietHopDong">
							<xsl:variable name="currentRows1" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								<td class="align-l"><xsl:value-of select="ct2"/></td>
								<td class="align-l"><xsl:value-of select="ct3_ten"/></td>
								<td class="align-l"><xsl:value-of select="ct4"/></td>
								<td class="align-l"><xsl:value-of select="ct5"/></td>
								<td class="align-l"><xsl:value-of select="ct6"/></td>
	         					<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct7,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct8,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct9,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
	         				</tr>	
							</xsl:for-each>	       				 
						</xsl:for-each>	
								<tr>
								   <td class="align-c"/>
								   <td class="align-c">Tổng cộng</td>
								   <td class="align-c"/>
								   <td class="align-c"/>
								   <td class="align-c"/>
								   <td class="align-c"/>
								   <td class="align-c"/>
								   <td class="align-c"/>
								   <td class="align-c"/>
								   <td class="align-c"/>
								   <td class="align-c"><xsl:value-of select="ihtkk:formatNumber($pl01/tongCong)"/></td>
								</tr>	
						
						 </table>
				</td>
			</tr>
				  
		</table>
      </div>	
      </div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_TT89"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		


	</xsl:template>		
</xsl:stylesheet>