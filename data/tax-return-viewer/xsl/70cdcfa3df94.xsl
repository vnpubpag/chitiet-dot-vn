<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguDatNuoc">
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
						<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau_"/>
                            ) </span>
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
	</xsl:template><xsl:template name="tkhaiHeader-03TNS">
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
						<b>[01]</b> Dầu thô: [ <xsl:if test="$tkchinh/Header/LoaiDauKhi/ct01 = 'true' "> X </xsl:if>]      
                        <b>[02]</b> Condensate: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct02 = 'true' "> X </xsl:if>]     
                        <b>[03]</b> Khí thiên nhiên: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct03 = 'true' "> X </xsl:if>] 
                    </td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[04]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[05]</b> Lần đầu: [X] <b>[06] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[05]</b> Lần đầu: [ ] <b>[06] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			
				<tr>
					<td>
						<br/>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3">
									<b>[07] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[08] Mã số thuế: </b>
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[09] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[10]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
								</td>
								<td colspan="2">
									<b>[11]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[12] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
								</td>
								<td>
									<b>[13] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
								</td>
								<td>
									<b>[14]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[15]</b> Hợp đồng dầu khí lô: <xsl:value-of select="$tkchinh/Header/ct19"/>
								</td>
							</tr>

							<tr>
								<td colspan="3">
									<b>[16] </b> Giấy phép đầu tư số: <xsl:value-of select="$tkchinh/Header/ct20_so"/>
ngày: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct20_ngay,'dd/mm/yyyy')"/> Do Bộ KH&amp;ĐT cấp
								</td>
							</tr>
						   <tr>
								<td colspan="3">
									<b>[17]</b>Tài khoản tiền gửi số: <xsl:value-of select="$tkchinh/Header/ct21_so"/>  mở tại NH: <xsl:value-of select="$tkchinh/Header/ct21_ten"/>
								</td>
							</tr>
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<br/>
										<b>[18] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT22/donViUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/Header/CT22/daiLyThue = 'true' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/Header/CT22/donViUyQuyen = 'true' ">
												<xsl:value-of select="$tkchinh/Header/tendonViUyQuyen"/> 
											</xsl:if>
											<xsl:if test="$tkchinh/Header/CT22/daiLyThue = 'true' ">
												<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
											</xsl:if>
										</b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[19] Mã số thuế: </b>
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								<tr colspan="3">
									<td>
										<b>[20]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[21]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
									</td>
									<td colspan="2">
										<b>[22] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[23]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
									</td>
									<td>
										<b>[24]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
									</td>
									<td>
										<b>[25]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[26] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số: <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
									</td>
									<td colspan="2"> ngày <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'yyyy')"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[18] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT22/donViUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/Header/CT22/daiLyThue = 'true' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/Header/CT22/donViUyQuyen = 'true' ">
												<xsl:value-of select="$tkchinh/tendonViUyQuyen"/>
											</xsl:if>
											<xsl:if test="$tkchinh/Header/CT22/daiLyThue = 'true' "> </xsl:if>
										</b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[19] Mã số thuế: </b>
									</td>
								</tr>
								<tr colspan="3">
									<td>
										<b>[20]</b> Địa chỉ: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[21]</b> Quận/Huyện: 
                                    </td>
									<td colspan="2">
										<b>[22] </b>Tỉnh/Thành phố:
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[23]</b> Điện thoại: 
                                    </td>
									<td>
										<b>[24]</b> Fax: 
                                    </td>
									<td>
										<b>[25]</b> E-mail: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[26] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số: 
                                    </td>
									<td colspan="2"> ngày  tháng  năm 
                                    </td>
								</tr>
							</xsl:if>
						</table>
					</td>
				</tr>
			</table>
		</div>
		<div class="giahan_div">
			<xsl:if test="$ttkthue/TKhaiThue/giaHan">
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
					<table>
						<tr>
							<td>[X]Gia hạn
                            </td>
						</tr>
						<tr>
							<td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
					<table>
						<tr>
							<td>[]Gia hạn
                            </td>
						</tr>
					</table>
				</xsl:if>
			</xsl:if>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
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
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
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
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Căn cứ Thông tư số 56/TT-BTC ngày 23/6/2008 của BTC'"/>
		 <xsl:call-template name="tkhaiHeader-03TNS">
		<xsl:with-param name="mauTKhai" select="'03A/TNS'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Xí nghiệp Liên doanh Dầu khí Vietsovpetro)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Chỉ tiêu</b></td>
						<td class="align-c"><b>Mã chỉ tiêu</b></td>
						<td class="align-c"><b>Đơn vị tính</b></td>
						<td class="align-c"><b>Năm trước chuyển sang</b></td>
						<td class="align-c"><b>Phát sinh năm nay</b></td>
						<td class="align-c"><b>Số đã nộp năm nay</b></td>
						<td class="align-c"><b>Số còn phải nộp</b></td>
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
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Sản lượng dầu khí xuất bán trong năm</td>
						<td class="align-c">[27]</td>
						<td>Thùng</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct31)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct31)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct31)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct31)"/></td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Giá bán</td>
						<td class="align-c">[28]</td>
						<td>USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct32)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct32)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct32)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct32)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Doanh thu thực hiện </td>
						<td class="align-c">[29]</td>
						<td>USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct33)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct33)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct33)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct33)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Thuế Tài nguyên</td>
						<td class="align-c">[30]</td>
						<td>USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct34)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct34)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct34)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct34)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td>Thuế Xuất nhập khẩu và các loại thuế khác (nếu có)</td>
						<td class="align-c">[31]</td>
						<td>USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct35)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct35)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct35)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct35)"/></td>
					</tr>
					<tr>
						<td class="align-c">6</td>
						<td>Chi phí để lại VSP</td>
						<td class="align-c">[32]</td>
						<td>USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct36)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct36)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct36)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct36)"/></td>
					</tr>
					<tr>
						<td class="align-c">7</td>
						<td>Lợi nhuận trước thuế </td>
						<td class="align-c">[33]</td>
						<td>USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct37)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct37)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct37)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct37)"/></td>
					</tr>
					<tr>
						<td class="align-c">8</td>
						<td>Tỷ lệ thuế TNDN tạm nộp</td>
						<td class="align-c">[34]</td>
						<td>%</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct38)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct38)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct38)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct38)"/></td>
					</tr>
					<tr>
						<td class="align-c">9</td>
						<td>Thuế TNDN tạm nộp </td>
						<td class="align-c">[35]</td>
						<td>USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct39)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct39)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct39)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct39)"/></td>
					</tr>
					<tr>
						<td class="align-c">10</td>
						<td>Lợi nhuận sau thuế </td>
						<td class="align-c">[36]</td>
						<td>USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct40)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct40)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct40)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct40)"/></td>
					</tr>
					<tr>
						<td class="align-c">11</td>
						<td>Lợi nhuận khác sau thuế (nếu có)</td>
						<td class="align-c">[37]</td>
						<td>USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct41)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct41)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct41)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct41)"/></td>
					</tr>
					<tr>
						<td class="align-c">12</td>
						<td>Tổng lợi nhuận sau thuế </td>
						<td class="align-c">[38]</td>
						<td>USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct42)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct42)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct42)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct42)"/></td>
					</tr>
					<tr>
						<td class="align-c">13</td>
						<td>Lợi nhuận sau thuế của phía Việt Nam được chia</td>
						<td class="align-c">[39]</td>
						<td>USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct43)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct43)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct43)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct43)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>Trong đó:</td>
						<td class="align-c"/>
						<td/>
						<td class="align-r"/>
					</tr>
					<tr>
						<td class="align-c"><i>14</i></td>
						<td><i>Nộp trực tiếp vào NSNN</i></td>
						<td class="align-c"><i>[39a]</i></td>
						<td><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct43a)"/></i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct43a)"/></i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct43a)"/></i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct43a)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>15</i></td>
						<td><i>Nộp tập trung về công ty mẹ (Tập đoàn DKVN )</i></td>
						<td class="align-c"><i>[39b]</i></td>
						<td><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct43b)"/></i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct43b)"/></i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct43b)"/></i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct43b)"/></i></td>
					</tr>
					<tr>
						<td class="align-c">16</td>
						<td>Các khoản thu khác (Khoản thu về hoa hồng dầu khí các loại, thu về đọc và sử dụng tài liệu dầu khí)</td>
						<td class="align-c">[40]</td>
						<td>USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct44)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct44)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct44)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct44)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>17</i></td>
						<td><i>Trong đó: - Khoản thu về hoa hồng dầu khí các loại.</i></td>
						<td class="align-c"><i>[40a]</i></td>
						<td><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct44a)"/></i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct44a)"/></i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct44a)"/></i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct44a)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>18</i></td>
						<td><i>                 - Khoản thu về đọc và sử dụng tài liệu dầu khí</i></td>
						<td class="align-c"><i>[40b]</i></td>
						<td><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/NamTruocChuyenSang/ct44b)"/></i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhatSinhNamNay/ct44b)"/></i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDaNopNamNay/ct44b)"/></i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoConPhaiNop/ct44b)"/></i></td>
					</tr>
				
				</table>
					<xsl:call-template name="tkhaiFooter"/>
					<br/>
								<div>         <b><u><i>Ghi chú:</i></u> </b></div> 
				<div><i>         - Chỉ tiêu[04]: Kỳ tính thuế là ngày, tháng, năm là ngày xuất bán đối với dầu thô; Kỳ tính thuế là tháng, năm là tháng xuất bán đối với khí thiên nhiên.      </i></div>
				<div><i>         - Chỉ tiêu [11]: Tên người nộp thuế là tên người điều hành, doanh nghiệp liên doanh hoặc công ty điều hành chung được các bên nhà thầu tham gia trong HĐDK ủy quyền thực hiện kê khai các khoản thuế phát sinh theo quy định.</i></div>
				<div><i>         - Trường hợp một NNT khai thác đồng thời dầu thô,       condensate và khí thiên nhiên thì kê khai thành từng tờ khai riêng biệt.</i></div>
				<div><i>         - TNDN: thu nhập doanh nghiệp; USD: Đô la Mỹ; VND: Đồng Việt Nam.     </i></div>
				<div><i>         - Số thuế TNDN dự kiến được miễn, giảm, người nộp thuế tự xác định theo các điều kiện ưu đãi được hưởng. Nếu trong cùng một lô xuất khẩu hoặc trong kỳ xuất bán cả dầu, khí, condensate thì kê khai riêng số liệu của các chỉ tiêu. Chỉ tiêu “Lô” đối với khí ghi theo tháng .</i></div>
				<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>

				</div>

		</div>

	</xsl:template>		
</xsl:stylesheet>