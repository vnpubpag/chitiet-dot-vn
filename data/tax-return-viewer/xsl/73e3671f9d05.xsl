<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_05_GTGT_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X]    <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ]   <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			
			</table>
						<br/>
						<table class="ttinnnt_table" width="100%">
						
							<tr>
								<td colspan="3">
									<b>[04] Tên người nộp thuế:</b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[05] </b>Mã số thuế: 
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
							<!-- <tr>
								<td>
									<b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
								</td>
								<td colspan="2">
									<b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
								</td>
								<td>
									<b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
								</td>
								<td>
									<b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
								</td>
							</tr> -->
						
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<br/>
										<b>[06] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b>
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[07] </b>Mã số thuế:
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								<!-- <tr colspan="3">
									<td>
										<b>[18]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[19]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
									</td>
									<td colspan="2">
										<b>[20] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[21]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
									</td>
									<td>
										<b>[22]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
									</td>
									<td>
										<b>[23]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
									</td>
								</tr> -->
								<tr>
									<td colspan="2">
										<b>[08] </b> Hợp đồng dịch vụ làm thủ tục về thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
									</td>
									<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[06] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[07]</b> Mã số thuế:
									</td>
								</tr>
								<!-- <tr colspan="3">
									<td>
										<b>[18]</b> Địa chỉ: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[19]</b> Quận/Huyện: 
                                    </td>
									<td colspan="2">
										<b>[20] </b>Tỉnh/Thành phố: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[21]</b> Điện thoại: 
                                    </td>
									<td>
										<b>[22]</b> Fax:
                                    </td>
									<td>
										<b>[23]</b> E-mail:
                                    </td>
								</tr> -->
								<tr>
									<td colspan="2">
										<b>[08] </b> Hợp đồng dịch vụ làm thủ tục về thuế: Số  
                                    </td>
									<td> Ngày:
                                    </td>
								</tr>
							</xsl:if>
								
							<tr>
								<td colspan="3">
									<b>[09]</b> Địa chỉ nơi có hoạt động xây dựng, chuyển nhượng BĐS: 
                                    <xsl:value-of select="$tkchinh/Header/ct09"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[09a]</b> Phường/xã:  
                                    <xsl:value-of select="$tkchinh/Header/ct09a_ten"/>
								</td>
								<!-- <td>
									<b>[09b]</b> Quận/Huyện:  
                                    <xsl:value-of select="$tkchinh/Header/ct09b_ten"/>
								</td> -->
								<td> <b>[09c] </b>Tỉnh/Thành phố:
                                    <xsl:value-of select="$tkchinh/Header/ct09c_ten"/>
								</td>
							</tr>
							
						</table>
					
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_05QTT_TT89">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%" class="align-c">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
			</tr>
			<tr>
				<td width="25%">
					Họ và tên: <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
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
	<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_05_GTGT_TT89">
		<xsl:with-param name="mauTKhai" select="'05/GTGT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với người nộp thuế tính thuế theo phương pháp khấu trừ có hoạt động xây dựng, chuyển nhượng bất động sản tại địa bàn cấp tỉnh khác nơi đóng trụ sở chính)'"/>
	 </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">          
                      		<div>     <b>I. Kê khai nghĩa vụ thuế:</b> </div>	
							<br/>
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
						        <table class="tkhai_table">
									<tr>
										<td class="align-c"><b>STT</b></td>
										<td class="align-c"><b>Hoạt động</b></td>
										<td class="align-c"><b>Doanh thu chưa có thuế giá trị gia tăng [21]</b></td>
										<td class="align-c"><b>Tỷ lệ (%) thuế giá trị gia tăng [22]</b></td>
									    <td class="align-c"><b>Thuế giá trị gia tăng phải nộp [23]=[21]x[22]</b></td>
									</tr>
									<tr>
										<td class="align-c">1</td>
										<td>Hoạt động xây dựng</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiNVThue/HDXayDung/ct21)"/></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiNVThue/HDXayDung/ct22)"/></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiNVThue/HDXayDung/ct23)"/></td>
									</tr>
									<tr>
										<td class="align-c">2</td>
										<td>Hoạt động chuyển nhượng bất động sản </td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiNVThue/HDChuyenNhuongBDS/ct21)"/></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiNVThue/HDChuyenNhuongBDS/ct22)"/></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiNVThue/HDChuyenNhuongBDS/ct23)"/></td>
									</tr>
									<tr>
										<td/>
										<td><b>Tổng cộng</b></td>
										<td class="align-r"><b>[24]</b> = <xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiNVThue/TongCong/ct24)"/></td>
										<td/>
										<td class="align-r"><b>[25]</b> = <xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiNVThue/TongCong/ct25)"/></td>
									</tr>
									</table>
									
									<div>     <b>II. Kê khai thông tin của hợp đồng xây dựng:</b> </div>	<br/>
					<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
					        <td class="align-c" rowspan="2"><b>Số hợp đồng</b></td>
				            <td class="align-c" rowspan="2"><b>Ngày hợp đồng</b></td>
				            <td class="align-c" rowspan="2"><b>Tên chủ đầu tư</b></td>
				            <td class="align-c" rowspan="2"><b>Mã số thuế của chủ đầu tư (nếu có)</b></td>
				            <td class="align-c" colspan="3"><b>Địa chỉ nơi có công trình</b></td>
				            <td class="align-c" rowspan="2"><b>Tổng giá trị hợp đồng (chưa có thuế GTGT)</b></td>
				            </tr>
			            <tr>
				            <td class="align-c"><b>Số nhà, đường phố</b></td>
				            <td class="align-c"><b>Xã/Phường/Đặc khu</b></td>
				            <!-- <td class="align-c"><b>Quận/huyện</b></td> -->
				            <td class="align-c"><b>Tỉnh/TP</b></td>
				        </tr>
				        
				        <xsl:for-each select="$tkchinh/BangChiTietHDXD/thongTinHDXD">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="soHopDong"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayHopDong,'dd/mm/yyyy')"/></td>
								<td class="align-l"><xsl:value-of select="tenChuDauTu"/></td>
								<td class="align-r"><xsl:value-of select="maSoThueCDT"/></td>
								<td class="align-l"><xsl:value-of select="soNha"/></td>
								<td class="align-l"><xsl:value-of select="phuong_xa_ten"/></td>
								<!-- <td class="align-l"><xsl:value-of select="quan_huyen_ten"/></td> -->
								<td class="align-l"><xsl:value-of select="tinh_tp_ten"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tongGiaTriHD)"/></td>
	         					
	         				</tr>	
	         		</xsl:for-each>	
				        
				        
				        	</table>
								<xsl:call-template name="tkhaiFooter_05QTT_TT89"/>
							<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</div>	
		</div>
		<table style="page-break-inside: avoid;width:100%"/>	
					</xsl:template>	

</xsl:stylesheet>