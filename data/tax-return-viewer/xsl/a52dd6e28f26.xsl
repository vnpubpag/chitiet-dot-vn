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
	</xsl:template><xsl:template name="tkhaiHeader-02TNDN-TT89">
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
							<xsl:if test="$tkchinh/cnbds ='1'">
								[X] Bất động sản          [ ] Tài sản khác 
							</xsl:if>
							<xsl:if test="$tkchinh/cnbds ='0'">
								[ ] Bất động sản          [X] Tài sản khác 
							</xsl:if>
							
						</td>
						<td class="align-l">
							<br/>
							<xsl:if test="$tkchinh/cnbds ='true' or $tkchinh/cnbds='1'">
								[X]    Tổ chức áp dụng phương pháp tỷ lệ trên doanh thu theo quy định của pháp luật về thuế TNDN có hoạt động chuyển nhượng bất động sản 	
								<br/>[ ]     Cơ quan thi hành án hoặc tổ chức có thẩm quyền bán đấu giá bất động sản, tài sản khác là tài sản bảo đảm thi hành án 
							</xsl:if>
							
						</td>
					</tr>
					<tr>
						<td class="align-l">
							<xsl:if test="$tkchinh/bds ='true' or $tkchinh/bds='1'">
								[ ]    Tổ chức áp dụng phương pháp tỷ lệ trên doanh thu theo quy định của pháp luật về thuế TNDN có hoạt động chuyển nhượng bất động sản 
								<br/>[X]     Cơ quan thi hành án hoặc tổ chức có thẩm quyền bán đấu giá bất động sản, tài sản khác là tài sản bảo đảm thi hành án 
								
							</xsl:if>
						</td>
					</tr>
					<tr>
						<td class="align-l">
							<xsl:if test="$tkchinh/tsk ='true' or $tkchinh/tsk='1'">
								[ ]    Tổ chức áp dụng phương pháp tỷ lệ trên doanh thu theo quy định của pháp luật về thuế TNDN có hoạt động chuyển nhượng bất động sản 
								<br/>[X]     Cơ quan thi hành án hoặc tổ chức có thẩm quyền bán đấu giá bất động sản, tài sản khác là tài sản bảo đảm thi hành án 
								
							</xsl:if>	
						</td>
					</tr>
					<tr>
						<td class="align-c">
							<br/>
							<b>[01]</b> Kỳ tính thuế: Lần phát sinh <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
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
			<table>
				<tr>
					<td>
						<br/>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3">
									<b>1. Bên chuyển nhượng:</b>
								</td>
								<tr/>
							</tr>
							<tr>
								<td colspan="3">
									<b>[04] </b>Tên tổ chức chuyển nhượng: 
									<xsl:value-of select="$tkchinh/ThongTinBenChuyenNhuong/ct04"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[05] </b>Mã số thuế: 
									<xsl:value-of select="$tkchinh/ThongTinBenChuyenNhuong/ct05"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<br/>
									<b>2. Bên nhận chuyển nhượng: </b>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[06]</b> Tên tổ chức/cá nhân nhận chuyển nhượng:
                                    <xsl:value-of select="$tkchinh/ThongTinBenNhanChuyenNhuong/ct06"/>
								</td>
							</tr>
							<tr>
								<td colspan="4" width="100%">
									<b>[07]</b> Mã số thuế/số định danh cá nhân/giấy tờ định danh của cá nhân:  
                                    <xsl:value-of select="$tkchinh/ThongTinBenNhanChuyenNhuong/ct07"/>
								</td>
							</tr>
							<tr>
								<td colspan="4">
									<b>[08]</b> Địa chỉ: 
								</td>
							</tr>
							<tr>
								<td colspan="4">	
									       <b>[08a]</b> Số nhà, đường phố: 
									<xsl:value-of select="$tkchinh/ThongTinBenNhanChuyenNhuong/CT08/diaChi"/>  
								</td>
							</tr>
							<tr>
								<td colspan="4">	
									       <b>[08b]</b> Xã/phường/đặc khu: 
									<xsl:value-of select="$tkchinh/ThongTinBenNhanChuyenNhuong/CT08/xaPhuong_ten"/>  
								</td>
							</tr>
							<tr>
								<td colspan="4">
									       <b>[08c]</b>Tỉnh/Thành phố: 
									<xsl:value-of select="$tkchinh/ThongTinBenNhanChuyenNhuong/CT08/tinhTP_ten"/>
								</td>
							</tr>
							<tr>
								<td colspan="4">
									<b>[09]</b> Địa chỉ bất động sản được chuyển nhượng:
								</td>
							</tr>
							<tr>
								<td colspan="4">
									        <b>[09a]</b> Số nhà, đường phố: 
                                    <xsl:value-of select="$tkchinh/ThongTinBenNhanChuyenNhuong/CT09/ct09a"/>  	
								</td>
							</tr>
							<tr>
								<td colspan="4">
								         <b>[09b]</b> Xã/phường/đặc khu: 
								 <xsl:value-of select="$tkchinh/ThongTinBenNhanChuyenNhuong/CT09/ct09b_ten"/>  </td>
							</tr>
							<tr>
								<td colspan="4">
								        <b>[09c] </b>Tỉnh/Tp:
                                    <xsl:value-of select="$tkchinh/ThongTinBenNhanChuyenNhuong/CT09/ct09c_ten"/>  </td>
							</tr>
							<tr>
								<td colspan="4">
									<br/>
									Theo Hợp đồng chuyển nhượng bất động sản, tài sản khác:									
                                </td>
							</tr>
							<table class="tkhai_table">
										<tr>
											<td class="align-c"><b>STT</b></td>
											<td class="align-c"><b>Số hợp đồng</b></td>
											<td class="align-c"><b>Ngày hợp đồng</b></td>
											<td class="align-c"><b>Ngày UBND xã/phường/đặc khu hoặc văn phòng công chứng xác nhận</b></td>
										</tr>
										<xsl:for-each select="$tkchinh/ThongTinBenNhanChuyenNhuong/BangChiTietBDS/NoiDungBatDongSan">
											<xsl:variable name="currentRows" select="position()"/>
											<tr>
												<td class="align-c"><xsl:value-of select="$currentRows"/></td>
												<td class="align-c"><xsl:value-of select="so_hd"/></td>
												<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngay_hd,'dd/mm/yyyy')"/></td>
												<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngay_congChung,'dd/mm/yyyy')"/></td>
											</tr>
										</xsl:for-each>
							</table>
							<tr>
								<td colspan="3">
									<br/>
									<b>3. Cơ quan thi hành án, tổ chức có thẩm quyền bán đấu giá bất động sản, tài sản khác là tài sản bảo đảm thi hành án</b>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[10]</b> Tên cơ quan/tổ chức:
                                    <xsl:value-of select="$tkchinh/ThongTinCoQuanBanDauGia/ct10"/>
								</td>
							</tr>
							<tr>
								<td colspan="4" width="100%">
									<b>[11]</b> Mã số thuế của cơ quan/tổ chức:  
                                    <xsl:value-of select="$tkchinh/ThongTinCoQuanBanDauGia/ct11"/>
								</td>
							</tr>
							<tr>
								<td colspan="4">
									<b>[12]</b> Địa chỉ:
                                    <xsl:value-of select="$tkchinh/ThongTinCoQuanBanDauGia/CT12/diaChi"/>  Xã/phường/đặc khu: 
								 <xsl:value-of select="$tkchinh/ThongTinCoQuanBanDauGia/CT12/xaPhuong_ten"/>  Tỉnh/Tp:
                                    <xsl:value-of select="$tkchinh/ThongTinCoQuanBanDauGia/CT12/tinhTP_ten"/>  
								</td>
							</tr>

							
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<br/>
										<b>[13] Tên đại lý thuế (nếu có): </b>
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[14] Mã số thuế: </b>
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[15] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
									</td>
									<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[13] Tên đại lý thuế (nếu có): </b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[14] Mã số thuế: </b>
									</td>
								</tr>
								<td colspan="3">
								<b>[15] </b> Hợp đồng đại lý thuế: Số    
										Ngày:
								</td>
							</xsl:if>
						</table>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_02TNDN_TT80">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số  89/2026/TT-BTC ngày 30 tháng 6 năm 2026  của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader-02TNDN-TT89">
		<xsl:with-param name="mauTKhai" select="'02/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với hoạt động chuyển nhượng bất động sản theo từng lần phát sinh)'"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
			   <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Chỉ tiêu</b></td>
						   <td class="align-c"><b>Mã chỉ tiêu</b></td>
						   <td class="align-c"><b>Số tiền</b></td>
						 </tr>
						 <tr>
						   <td class="align-c"><i>(1)</i></td>
						   <td class="align-c"><i>(2)</i></td>
						   <td class="align-c"><i>(3)</i></td>
						   <td class="align-c"><i>(4)</i></td>
						 </tr>
					 <tr>
						   <td class="align-c">1</td>
						   <td class="align-l">Doanh thu từ hoạt động chuyển nhượng</td>
						   <td class="align-c"><b>[16]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct16)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2</td>
						   <td class="align-l">Chi phí từ hoạt động chuyển nhượng</td>
						   <td class="align-c"><b>[17]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct17)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.1</td>
						   <td class="align-l">- Giá vốn</td>
						   <td class="align-c"><b>[18]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct18)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.2</td>
						   <td class="align-l">- Chi phí đền bù thiệt hại về đất</td>
						   <td class="align-c"><b>[19]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct19)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.3</td>
						   <td class="align-l">- Chi phí đền bù thiệt hại về hoa màu</td>
						   <td class="align-c"><b>[20]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct20)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.4</td>
						   <td class="align-l">- Chi phí cải tạo san lấp mặt bằng</td>
						   <td class="align-c"><b>[21]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct21)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.5</td>
						   <td class="align-l">- Chi phí đầu tư xây dựng kết cấu hạ tầng</td>
						   <td class="align-c"><b>[22]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct22)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.6</td>
						   <td class="align-l">- Chi phí khác</td>
						   <td class="align-c"><b>[23]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">3</td>
						   <td class="align-l">Thu nhập từ hoạt động chuyển nhượng ([24]=[16]-[17])</td>
						   <td class="align-c"><b>[24]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">4</td>
						   <td class="align-l">Thuế suất thuế TNDN</td>
						   <td class="align-c"><b>[25]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">5</td>
						   <td class="align-l"><b>Thuế TNDN phải nộp ([26]=[24] x [25])</b></td>
						   <td class="align-c"><b>[26]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/></td>
						 </tr>  
					 </table>
		 </div>		
      </div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
   <div class="ghichu">   
		<xsl:call-template name="tkhaiFooter_02TNDN_TT80"/>
		<!-- <div><i><u><b>Ghi chú:</b></u> - TNDN: Thu nhập doanh nghiệp </i></div><br/> -->
	</div>
<div id="sigDiv"/>
</td>
</tr>
</table>	
      	</xsl:template>		
</xsl:stylesheet>