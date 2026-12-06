<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader-KHBS01_1_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		   <!-- Phụ lục 01-1/KHBS tờ khai 02/TK-SDDPNN TT80 -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL01_1_KHBS"/>	
		<xsl:variable name="KHBS01_1" select="HSoThueDTu/HSoKhaiThue/PLuc/PL01_1_KHBS"/>
		<div class="header_div">
			<table class="ttinnnt_table" style="width:100%">
				<tr>
					<td style="width:77%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
						<br/><b>BẢN GIẢI TRÌNH KHAI BỔ SUNG</b>
						<br/><i>(Kèm theo Tờ khai bổ sung mẫu số 01/KHBS)</i>
					</td>
					<td style="width:23% ; vertical-align: top;" rowSpan="5" align="top">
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
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
			</table>
			<br/>
			<!-- <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div> -->
			<div><b>[01] </b>Mẫu tờ khai: <xsl:value-of select="$KHBS01_1/Header/tenTKhai"/></div>
			<table class="ttinnnt_table">
				<tr>
					<td>	<b>[02]</b> Mã giao dịch điện tử: <xsl:value-of select="$KHBS01_1/Header/maGiaoDich"/></td>
				</tr>
				<tr>
					<td class="align-l">
						<b>[03]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td> <b>[04] </b>Bổ sung lần thứ:  <xsl:value-of select="$KHBS01_1/Header/soLan"/></td>
				</tr>
				<tr>
					<td>
						<b>[05]</b> Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[06]</b> Mã số thuế: 
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
			</table>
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
		<xsl:variable name="moTaBieuMau" select="''"/>
		 <xsl:variable name="ghiChuPL" select="''"/>
		 
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL01_1_KHBS"/>	
		<xsl:variable name="KHBS01_1" select="HSoThueDTu/HSoKhaiThue/PLuc/PL01_1_KHBS"/>
			<xsl:call-template name="tkhaiHeader-KHBS01_1_TT89">
		<xsl:with-param name="mauTKhai" select="'01-1/KHBS'"/>
		<xsl:with-param name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 06 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:with-param name="tenPL" select="'BẢN GIẢI TRÌNH KHAI BỔ SUNG'"/>
		<xsl:with-param name="ghiChuPL" select="' (Kèm theo Tờ khai bổ sung mẫu số 01/KHBS)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<div class="align-l"><b>A. Thông tin khai bổ sung:</b></div>
				
					<table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Tên chỉ tiêu điều chỉnh/ Tên hàng hóa, dịch vụ</b></td>
							<td class="align-c"><b>Mã số chỉ tiêu</b></td>
							<td class="align-c"><b>Số đã kê khai</b></td>
							<td class="align-c"><b>Số điều chỉnh</b></td>
							<td class="align-c"><b>Chênh lệch/thay đổi giữa số điều chỉnh với số đã kê khai</b></td>
							<td colspan="2" class="align-c"><b>Điều chỉnh tăng/giảm nghĩa vụ thuế</b></td>
							<td class="align-c"><b>Lý do</b></td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)=(5)-(4)</td>
							<td class="align-c">(7a) Số tiền</td>
							<td class="align-c">(7b) Đơn vị tiền</td>
							<td class="align-c">(8)</td>
						</tr>
						<xsl:for-each select="$KHBS01_1/Muc_A/DSachHSo/BKeHSo">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><b><xsl:value-of select="ten_HSo"/></b></td>
	         					<td/>
								<td/>
								<td/>
								<td/>
								<td/>
								<td/>
								<td/>
	         				</tr>
							<xsl:for-each select="CTietHSo/ChiTiet">
									<tr>
										<td class="align-l"/>
										<td class="align-l">
										<xsl:if test="ct2_ten != ''">
											<xsl:value-of select="ct2_ten"/>
										</xsl:if>
										<xsl:if test="ct3_1_ten != ''">
											<xsl:value-of select="ct3_1_ten"/>
										</xsl:if>
										<xsl:if test="ct3_2_ten != ''">
											<xsl:value-of select="ct3_2_ten"/>
										</xsl:if>
										</td>
										<td class="align-l"><xsl:value-of select="ct3_ma"/> - <xsl:value-of select="ct3_ten"/></td>
										<td class="align-r"><xsl:value-of select="ct04"/></td>
										<td class="align-r"><xsl:value-of select="ct05"/></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct06)"/></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
										<td class="align-c"><xsl:value-of select="ma_DonViTien"/></td>
										<td class="align-l"><xsl:value-of select="ct8"/></td>
									</tr>
								</xsl:for-each>
					</xsl:for-each>
					        <xsl:for-each select="$KHBS01_1/Muc_A/DSachHSo/TongCong/TongCong_7">
					        <tr>
								<td/>
								<td class="align-l" colspan="4"><b>Tổng cộng (tăng +, giảm -) phải nộp: </b></td>
								<td class="align-c"><b>[7a]</b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(ct7)"/></b></td>
								<td class="align-c"><b><xsl:value-of select="ma_DonViTien"/></b></td>
								<td class="align-c">\</td>
	         		        </tr>
	         		        </xsl:for-each>
							 <xsl:for-each select="$KHBS01_1/Muc_A/DSachHSo/TongCong/TongCong_8">
							<tr>
								<td/>
								<td class="align-l" colspan="4"><b>Tổng cộng (tăng +, giảm -) khấu trừ: </b></td>
								<td class="align-c"><b>[08]</b></td>
								<td class="align-r"><b> <xsl:value-of select="ihtkk:formatNumber(ct8)"/></b></td>
								<td class="align-c"><b><xsl:value-of select="ma_DonViTien"/></b></td>
								<td class="align-c">\</td>
	         		        </tr>
	         		        </xsl:for-each>
	         		        <xsl:for-each select="$KHBS01_1/Muc_A/DSachHSo/TongCong/TongCong_9">
							<tr>
								<td/>
								<td class="align-l" colspan="4"><b>Tổng cộng (tăng +, giảm -) đề nghị hoàn:</b></td>
								<td class="align-c"><b>[09]</b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(ct9)"/></b></td>
								<td class="align-r"><b><xsl:value-of select="ma_DonViTien"/></b></td>
								<td class="align-c">\</td>
	         		        </tr>
	         		        </xsl:for-each>
					</table>
				</div>
				<div class="align-l"><b>B. Tài liệu kèm theo (nếu có):</b></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Tên chỉ tiêu điều chỉnh/ Tên hàng hóa, dịch vụ</b></td>
					</tr>
					<xsl:for-each select="$KHBS01_1/Muc_B/CTietTaiLieu">
					<xsl:variable name="currentRows" select="position()"/>
						<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ten_TLieu"/></td>
						</tr>
					</xsl:for-each>
				</table>
		</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
   <div class="ghichu">   
		<xsl:call-template name="tkhaiFooter_TT89"/>
	</div>
<div id="sigDiv"/>
</td>
</tr>
</table>
	</xsl:template>		
</xsl:stylesheet>